using System;
using System.Collections.Generic;
using MeshCombineStudio;
using UnityEngine;
using UnityEngine.SceneManagement;

public class SceneLoader : MonoBehaviour
{
	[Serializable]
	public class LandmarkDataConnection
	{
		public string bundleKey;

		public List<LandmarkData> landmarkData = new List<LandmarkData>();

		public LandmarkDataConnection(string bundleKey, LandmarkData data)
		{
			this.bundleKey = bundleKey;
			landmarkData.Add(data);
		}
	}

	public enum LoadSetting
	{
		DoNotLoad = 0,
		LoadAll = 1
	}

	[Serializable]
	public class LandmarkData
	{
		public GameObject go;

		public Landmark landmark;

		public uint index;

		public LandmarkData(GameObject go, Landmark landmark, uint index)
		{
			this.go = go;
			this.landmark = landmark;
			this.index = index;
		}
	}

	public LoadSetting atStartLoadSetting = LoadSetting.LoadAll;

	public Scene scene;

	public List<AsyncOperation> asyncOperations = new List<AsyncOperation>();

	public List<LandmarkData> loadedLandmarks = new List<LandmarkData>();

	public List<LandmarkDataConnection> loadedLandmarkConnections = new List<LandmarkDataConnection>();

	private int loadedScenesCount;

	private int scenesToLoadCount;

	private bool landmarksLoadStarted;

	public float LoadSceneProgressNormalized
	{
		get
		{
			if (Raft_Network.IsAllLandmarksLoaded)
			{
				return 1f;
			}
			return Mathf.Clamp01((float)loadedScenesCount / (float)scenesToLoadCount);
		}
	}

	private void Awake()
	{
		ComponentManager<SceneLoader>.Value = this;
		if (!Application.isEditor)
		{
			atStartLoadSetting = LoadSetting.LoadAll;
		}
		if (atStartLoadSetting == LoadSetting.DoNotLoad)
		{
			scenesToLoadCount = 0;
		}
		else
		{
			scenesToLoadCount = SceneManager.sceneCountInBuildSettings - 2;
		}
		if (Raft_Network.GameSceneName != "MainScene")
		{
			scenesToLoadCount--;
		}
	}

	private void OnDestroy()
	{
		asyncOperations.Clear();
		loadedLandmarks.Clear();
		loadedLandmarkConnections.Clear();
	}

	public GameObject SpawnLandmarkFromUniqueIndex(int index)
	{
		GameObject gameObject = null;
		foreach (LandmarkData loadedLandmark in loadedLandmarks)
		{
			if (index == loadedLandmark.index)
			{
				if (loadedLandmark.go == null)
				{
					Debug.Log("Can't spawn landmark with index " + index + " from addressable system");
				}
				else
				{
					gameObject = loadedLandmark.go;
				}
				break;
			}
			if (gameObject != null)
			{
				break;
			}
		}
		if (gameObject == null)
		{
			Debug.Log("Unable to find dictionary key with index " + index);
		}
		return gameObject;
	}

	public List<LandmarkData> GetLandmarksFromAssetBundleKey(string bundleKey)
	{
		return loadedLandmarkConnections.Find((LandmarkDataConnection c) => c.bundleKey == bundleKey)?.landmarkData;
	}

	public void LoadScenes()
	{
		if (atStartLoadSetting == LoadSetting.DoNotLoad || scenesToLoadCount == 0)
		{
			Raft_Network.IsAllLandmarksLoaded = true;
			return;
		}
		// RaftPort: idempotency guard - never load the same 38 landmark scenes Additive twice.
		if (landmarksLoadStarted)
		{
			return;
		}
		landmarksLoadStarted = true;
		StartCoroutine(LoadScenesBatchRoutine());
	}

	// RaftPort: bounded-concurrency landmark loading. Original fired all 38 LoadSceneAsync calls in one frame,
	// spiking peak RSS (deserialization buffers + combined meshes of 38 islands simultaneously). Every island is still loaded.
	private System.Collections.IEnumerator LoadScenesBatchRoutine()
	{
		var pending = new Queue<int>();
		for (int idx = 2; idx < scenesToLoadCount + 2; idx++)
		{
			pending.Enqueue(idx);
		}
		var inFlight = new List<KeyValuePair<AsyncOperation, string>>();
		int totalPlanned = Mathf.Max(1, scenesToLoadCount);
		int lastCleanupMark = 0;

		while (pending.Count > 0 || inFlight.Count > 0)
		{
			while (pending.Count > 0 && inFlight.Count < 2)
			{
				int nextIdx = pending.Dequeue();
				string sceneName = NameFromIndex(nextIdx);
				Helper.LogBuild("SceneLoader: Loading " + sceneName);
				AsyncOperation async = SceneManager.LoadSceneAsync(sceneName, LoadSceneMode.Additive);
				if (async == null)
				{
					Debug.LogWarning("SceneLoader: LoadSceneAsync returned null for " + sceneName);
					scenesToLoadCount--;
					continue;
				}
				asyncOperations.Add(async);
				inFlight.Add(new KeyValuePair<AsyncOperation, string>(async, sceneName));
			}

			for (int j = inFlight.Count - 1; j >= 0; j--)
			{
				KeyValuePair<AsyncOperation, string> pair = inFlight[j];
				if (pair.Key.isDone)
				{
					inFlight.RemoveAt(j);
					asyncOperations.Remove(pair.Key);
					Scene scene = SceneManager.GetSceneByName(pair.Value);
					if (scene.IsValid() && scene.isLoaded)
					{
						OnSceneActivate(scene);
					}
					else
					{
						loadedScenesCount++;
					}
					Helper.LogBuild("SceneLoader: Finished " + pair.Value);
				}
			}

			if (loadedScenesCount - lastCleanupMark >= 10 && inFlight.Count == 0)
			{
				lastCleanupMark = loadedScenesCount;
				Resources.UnloadUnusedAssets();
				System.GC.Collect();
				RaftPort.PortLog.Stage("LANDMARK_LOAD_PROGRESS", "loaded=" + loadedScenesCount + "/" + totalPlanned);
			}

			yield return null;
		}

		asyncOperations.Clear();
		Resources.UnloadUnusedAssets();
		if (loadedScenesCount >= Mathf.Max(0, scenesToLoadCount))
		{
			Raft_Network.IsAllLandmarksLoaded = true;
		}
		RaftPort.PortLog.Stage("LANDMARK_LOAD_DONE", "loaded=" + loadedScenesCount + " target=" + scenesToLoadCount + " allLoaded=" + Raft_Network.IsAllLandmarksLoaded);
	}

	private static void ReleaseCombinedMeshCpuCopies(GameObject islandRoot)
	{
		try
		{
			var colMeshes = new System.Collections.Generic.HashSet<Mesh>();
			foreach (var mc in islandRoot.GetComponentsInChildren<MeshCollider>(true))
				if (mc != null && mc.sharedMesh != null) colMeshes.Add(mc.sharedMesh);
			foreach (var mf in islandRoot.GetComponentsInChildren<MeshFilter>(true))
			{
				if (mf == null) continue;
				Mesh m = mf.sharedMesh;
				if (m == null || !m.isReadable || colMeshes.Contains(m)) continue;
				m.UploadMeshData(true);
			}
		}
		catch { }
	}

	private void OnSceneActivate(Scene scene)
	{
		loadedScenesCount++;
		GameObject[] rootGameObjects = scene.GetRootGameObjects();
		if (rootGameObjects.Length != 0)
		{
			GameObject gameObject = rootGameObjects[0];
			MeshCombiner[] componentsInChildren = gameObject.GetComponentsInChildren<MeshCombiner>(includeInactive: true);
			foreach (MeshCombiner meshCombiner in componentsInChildren)
			{
				if (meshCombiner != null && meshCombiner.combineInRuntime)
				{
					meshCombiner.ManuallyCombine_RAFT(scene.name);
				}
			}
			ReleaseCombinedMeshCpuCopies(gameObject);
			gameObject.SetActiveSafe(value: false);
			Landmark component = gameObject.GetComponent<Landmark>();
			if (!(component != null))
			{
				Debug.Log("landmark is null on loaded scene, probably something wrong.", gameObject.transform.gameObject);
				scenesToLoadCount--;
				return;
			}
			InitializeLoadedLandmark(component);
			AddLoadedLandmark(gameObject, component);
			gameObject.SetActiveSafe(value: false);
		}
		if (loadedScenesCount >= scenesToLoadCount)
		{
			Raft_Network.IsAllLandmarksLoaded = true;
		}
	}

	private void AddLoadedLandmark(GameObject go, Landmark landmark)
	{
		LandmarkData landmarkData = new LandmarkData(go, landmark, landmark.uniqueLandmarkIndex);
		loadedLandmarks.Add(landmarkData);
		AddDictionairyConnection(landmarkData, landmark.name);
		landmark.Initialize();
	}

	private void TrackAddressableLandmark(string assetBundleKey, LandmarkData landmarkData)
	{
		foreach (LandmarkDataConnection loadedLandmarkConnection in loadedLandmarkConnections)
		{
			if (loadedLandmarkConnection.bundleKey == assetBundleKey)
			{
				loadedLandmarkConnection.landmarkData.AddUniqueOnly(landmarkData);
				return;
			}
		}
		loadedLandmarkConnections.Add(new LandmarkDataConnection(assetBundleKey, landmarkData));
	}

	private void AddDictionairyConnection(LandmarkData landmarkData, string landmarkName)
	{
		string[] array = landmarkName.Split(char.Parse("#"));
		if (!array[0].IsNullOrEmpty() && !array[1].IsNullOrEmpty())
		{
			int.Parse(array[0]);
			string assetBundleKey = array[1];
			TrackAddressableLandmark(assetBundleKey, landmarkData);
		}
	}

	private void InitializeLoadedLandmark(Landmark landmark)
	{
		landmark.Initialize();
		if (!GameManager.IsLeavingGame && !WorldManager.AllLandmarks.Contains(landmark))
		{
			WorldManager.AllLandmarks.Add(landmark);
		}
	}

	private static string NameFromIndex(int BuildIndex)
	{
		string scenePathByBuildIndex = SceneUtility.GetScenePathByBuildIndex(BuildIndex);
		int num = scenePathByBuildIndex.LastIndexOf('/');
		string text = scenePathByBuildIndex.Substring(num + 1);
		return text[..text.LastIndexOf('.')];
	}
}
