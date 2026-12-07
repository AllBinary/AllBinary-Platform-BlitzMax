' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.osgi
' juses RunnableInterface LogUtil CommonStrings InputAutomationBundleActivator BasicArrayList BasicArrayListD Thread Exception Bundle URL StdUtil HashMap File FileInputStream JarInputStream Manifest Constants JSystem BasicFileFilterUtil FileFilter SubDirectory FileWrapperUtil BundleContext CommonLabels Set TimeDelayHelper

Type InputAutomationNewBundleRunnable Extends JObject Implements RunnableInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field inputAutomationBundleActivator_InputAutomationNewBundleRunnable_t:InputAutomationBundleActivator
    Field running_InputAutomationNewBundleRunnable:Int
    Field fileBasicArrayList_InputAutomationNewBundleRunnable:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationNewBundleRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_InputAutomationNewBundleRunnable:InputAutomationNewBundleRunnable(inputAutomationBundleActivator_l:InputAutomationBundleActivator)
        Self.jfields_InputAutomationNewBundleRunnable()
        Self.inputAutomationBundleActivator_InputAutomationNewBundleRunnable_t = inputAutomationBundleActivator_l
        Self.fileBasicArrayList_InputAutomationNewBundleRunnable = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method setThread(thread_l:Thread)
    End Method
    

    Method isRunning:Int()
        Return Self.running_InputAutomationNewBundleRunnable
    End Method
    

    Method setRunning(running:Int)
        Self.running_InputAutomationNewBundleRunnable = running
    End Method
    

    Method updateModules()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "updateModules")
        Local list:BasicArrayList = Self.findNewModules()
        Local size:Int = list.size()
        Local bundle_l:Bundle
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            bundle_l = Self.install(URL(list.get(index)))
            If bundle_l <> Null Then
                bundle_l.start(InputAutomationNewBundleRunnable_S.jc().MODULES_START_LEVEL)
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method getAllJarSymbolicNameHashMap:HashMap()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getAllJarSymbolicNameHashMap")
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local jarFileBasicArrayList:BasicArrayList = Self.getJarModuleFileBasicArrayList()
        Self.logUtil_t.putF("Jar Module Files: " + JR.str(jarFileBasicArrayList), Self, "getAllJarSymbolicNameHashMap")
        Local size:Int = jarFileBasicArrayList.size()
        Local file_l:File
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            file_l = jcast_InputAutomationNewBundleRunnable_file(jarFileBasicArrayList.get(index))
            If (Not file_l.isDirectory()) Then
                Local fileInputStream_l:FileInputStream = New FileInputStream.jinit_FileInputStream(file_l)
                Local jarInputStream_l:JarInputStream = New JarInputStream.jinit_JarInputStream(fileInputStream_l)
                Local manifest_l:Manifest = jarInputStream_l.getManifest()
                If manifest_l = Null Then
                Else
                    Local symbolicName:String = manifest_l.getMainAttributes().getValue(Constants_S.jc().BUNDLE_SYMBOLICNAME)
                    If symbolicName <> Null Then
                        hashMap_l.put(symbolicName, New URL.jinit_URL(InputAutomationNewBundleRunnable_S.jc().FILE + file_l.getAbsolutePath()))
                    End If
                End If
            End If
                index :+ 1
            Wend
        End If
        Return hashMap_l
    End Method
    

    Method getJarModuleFileBasicArrayList:BasicArrayList()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getJarModuleFileBasicArrayList")
        Local baseJarPath:String = JSystem_S.getProperty(InputAutomationNewBundleRunnable_S.jc().JAR_DIR_PROP)
        If (baseJarPath).StartsWith(InputAutomationNewBundleRunnable_S.jc().FILE) Then
            baseJarPath = (baseJarPath)[(InputAutomationNewBundleRunnable_S.jc().FILE).Length..]
        End If
        Local jarFileFilter:FileFilter = BasicFileFilterUtil_S.getInstance(".jar")
        Local path:String = baseJarPath + InputAutomationNewBundleRunnable_S.jc().INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH
        Self.logUtil_t.putF("Path: " + path, Self, "getJarModuleFileBasicArrayList")
        Local file_l:File = New File.jinit_File(path)
        Self.logUtil_t.putF((("File: " + file_l.getAbsolutePath()) + " isDirectory: ") + JR.bstr(file_l.isDirectory()), Self, "getJarModuleFileBasicArrayList")
        Return SubDirectory_S.getInstance().search(jarFileFilter, FileWrapperUtil_S.wrapFile(file_l))
    End Method
    

    Method getInstalledJarSymbolicNameBasicArrayList:BasicArrayList()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getInstalledJarSymbolicNameBasicArrayList")
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local bundleContext_l:BundleContext = InputAutomationBundleActivator_S.getBundleContext()
        Local bundleArray:Bundle[] = bundleContext_l.getBundles()
        If bundleArray <> Null Then
            Self.logUtil_t.putF("bundleArray: " + String(bundleArray.Length), Self, "getInputAutomationModuleServices")
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < bundleArray.Length
                Local bundle_l:Bundle = bundleArray[index]
                vector.add(bundle_l.getSymbolicName())
                    index :+ 1
                Wend
            End If
        End If
        Return vector
    End Method
    

    Method isInstalled:Int(symbolicName:String)
        Self.logUtil_t.putF(CommonLabels_S.getInstance().START + symbolicName, Self, "isInstalled")
        Local list:BasicArrayList = Self.getInstalledJarSymbolicNameBasicArrayList()
        Local size:Int = list.size()
        Local nextSymbolicName:String = ""
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            nextSymbolicName = String(list.get(index))
            If (nextSymbolicName).Compare(symbolicName) = 0 Then
                Return True
            End If
                index :+ 1
            Wend
        End If
        Return False
    End Method
    

    Method findNewModules:BasicArrayList()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "findNewModules")
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local hashMap_l:HashMap = Self.getAllJarSymbolicNameHashMap()
        Self.logUtil_t.putF("All: " + JR.str(hashMap_l), Self, "findNewModules")
        Local set_l:Set = hashMap_l.keySet()
        Local symbolicNameArray:Object[] = set_l.toArray()
        Local size:Int = symbolicNameArray.Length
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            Local symbolicName:String = String(symbolicNameArray[index])
            If (Not Self.isInstalled(symbolicName)) Then
                vector.add(hashMap_l.get(symbolicName))
            End If
                index :+ 1
            Wend
        End If
        Return vector
    End Method
    

    Method install:Bundle(url_l:URL)
        Self.logUtil_t.putF(CommonLabels_S.getInstance().START + JR.str(url_l), Self, "install")
        Local bundleContext_l:BundleContext = InputAutomationBundleActivator_S.getBundleContext()
        Return bundleContext_l.installBundle(url_l.toString())
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.RUN)
            Self.setRunning(True)
            Local timeHelper:TimeDelayHelper = New TimeDelayHelper.jinit_TimeDelayHelper(1000)
            #jl6
            While Self.isRunning()
                timeHelper.setStartTimeTNT()
                Self.logUtil_t.putF(CommonLabels_S.getInstance().ELAPSED + String(timeHelper.getElapsedTNT()), Self, Self.commonStrings_t.RUN)
                Self.updateModules()
                Exit jl6
            Wend
            Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
End Type

Type InputAutomationNewBundleRunnable_S
    Global jinst:InputAutomationNewBundleRunnable_S
    Field FILE:String
    Field JAR_DIR_PROP:String
    Field INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH:String
    Field MODULES_START_LEVEL:Int

    Function jc:InputAutomationNewBundleRunnable_S()
        If jinst = Null Then
            jinst = New InputAutomationNewBundleRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.FILE = "file:"
        Self.JAR_DIR_PROP = "org.knopflerfish.gosg.jars"
        Self.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH = "ia/auto"
        Self.MODULES_START_LEVEL = 8
    End Method
End Type

Function jcast_InputAutomationNewBundleRunnable_file:File(o:Object)
    Return File(o)
End Function

