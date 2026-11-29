' Generated Code Do Not Modify
' package org.allbinary.input.automation.robot
' juses Exception LogUtil CommonStrings StdUtil ABHashtable HelpSetListener GraphicsEnvironment GraphicsDevice InputRobotInterface InputRobot HelpSet JavaHelpSetNotifier HelpSetEvent Set Iterator Collection InterfaceUtil SecuredNativeLibraryInterface

Type InputRobotFactory Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_InputRobotFactory_t:CommonStrings
    Field hashtable_InputRobotFactory:ABHashtable
    Field helpSetListenerInterface_InputRobotFactory:HelpSetListener

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputRobotFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_InputRobotFactory_t = CommonStrings_S.getInstance()
        Self.hashtable_InputRobotFactory = StdUtil_S.getInstance().createHashtable()
    End Method
    

    Method jinit_InputRobotFactory:InputRobotFactory()
        Self.jfields_InputRobotFactory()
        Try
            Local graphenv:GraphicsEnvironment = GraphicsEnvironment_S.getLocalGraphicsEnvironment()
            Local screens:GraphicsDevice[] = graphenv.getScreenDevices()
            Local inputRobotInterface_l:InputRobotInterface
            If 1 Then
                Local i:Int = 0
                #jl1
                While i < screens.Length
                inputRobotInterface_l = InputRobotInterface(New InputRobot.jinit_InputRobot(screens[i]))
                Self.logUtil_t.putF("Adding Robot: " + inputRobotInterface_l.getName(), Self, "getRobots")
                Self.get().put(inputRobotInterface_l.getName(), inputRobotInterface_l)
                    i :+ 1
                Wend
            End If
            Self.logUtil_t.putF("Number Of Robots: " + String(Self.hashtable_InputRobotFactory.size()), Self, "getRobots")
        Catch e:Exception
            Self.logUtil_t.putF(Self.commonStrings_InputRobotFactory_t.EXCEPTION, Self, Self.commonStrings_InputRobotFactory_t.CONSTRUCTOR)
        End Try
        Return Self
    End Method
    

    Method addListener(helpSetListenerInterface:HelpSetListener)
        Self.helpSetListenerInterface_InputRobotFactory = helpSetListenerInterface
    End Method
    

    Method add(inputRobotInterface_l:InputRobotInterface)
        Self.logUtil_t.putF("Adding InputRobotInterface: " + inputRobotInterface_l.getName(), Self, "add")
        Self.get().put(inputRobotInterface_l.getName(), inputRobotInterface_l)
        Local helpSet_l:HelpSet = inputRobotInterface_l.getHelpSet()
        If Self.helpSetListenerInterface_InputRobotFactory <> Null Then
            If helpSet_l <> Null Then
                If (Not JavaHelpSetNotifier_S.isNotified(helpSet_l)) Then
                    Local helpSetEvent_l:HelpSetEvent = New HelpSetEvent.jinit_HelpSetEvent(Self, helpSet_l, HelpSetEvent_S.jc().HELPSET_ADDED)
                    Self.helpSetListenerInterface_InputRobotFactory.helpSetAdded(helpSetEvent_l)
                End If
            Else
                Self.logUtil_t.putF("Null HelpSet For: " + inputRobotInterface_l.getName(), Self, "add")
            End If
        Else
            Self.logUtil_t.putF("No HelpSet Listener", Self, "add")
        End If
    End Method
    

    Method loadLibraries()
        Local set_l:Set = Self.get().keySet()
        Self.logUtil_t.putF("Loading Libraries", Self, "loadLibraries")
        Local nameArray:Object[] = set_l.toArray()
        Local size:Int = nameArray.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local inputRobotInterface_l:InputRobotInterface = InputRobotFactory_S.getInstance().get(String(nameArray[index]))
            InputRobotFactory_S.loadLibrary(inputRobotInterface_l)
                index :+ 1
            Wend
        End If
    End Method
    

    Method unloadLibraries()
        Self.logUtil_t.putF("Unloading Libraries", Self, "unloadLibraries")
        Local set_l:Set = Self.get().keySet()
        Local inputRobotInterface_l:InputRobotInterface
        Local inputRobotArray:Object[] = set_l.toArray()
        Local size:Int = inputRobotArray.Length
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            inputRobotInterface_l = Self.get(String(inputRobotArray[index]))
            If InterfaceUtil_S.isImplemented("SecuredNativeLibraryInterface", inputRobotInterface_l) Then
                Self.logUtil_t.putF("Unloading Library: " + inputRobotInterface_l.getName(), Self, "unloadLibraries")
                Local securedNativeLibraryInterface_l:SecuredNativeLibraryInterface = SecuredNativeLibraryInterface(inputRobotInterface_l)
                securedNativeLibraryInterface_l.unload()
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method get:ABHashtable()
        Return Self.hashtable_InputRobotFactory
    End Method
    

    Method get:InputRobotInterface(name:String)
        Self.logUtil_t.putF("Getting Robot: " + name, Self, "getRobots")
        Return InputRobotInterface(Self.hashtable_InputRobotFactory.get(name))
    End Method
End Type

Type InputRobotFactory_S
    Global jinst:InputRobotFactory_S
    Field inputRobotFactory_t:InputRobotFactory

    Function jc:InputRobotFactory_S()
        If jinst = Null Then
            jinst = New InputRobotFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.inputRobotFactory_t = New InputRobotFactory.jinit_InputRobotFactory()
    End Method
    

    Function getInstance:InputRobotFactory()
        Return InputRobotFactory_S.jc().inputRobotFactory_t
    End Function
    

    Function loadLibraries(collection_l:Collection)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        logUtil_l.putF("Loading Libraries", "InputRobotFactory", "loadLibraries")
        Local iterator_l:Iterator = collection_l.iterator()
        #jl3
        While iterator_l.hasNext()
            InputRobotFactory_S.loadLibrary(InputRobotInterface(iterator_l.next_()))
        Wend
    End Function
    

    Function loadLibrary(inputRobotInterface_l:InputRobotInterface)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        If InterfaceUtil_S.isImplemented("SecuredNativeLibraryInterface", inputRobotInterface_l) Then
            logUtil_l.putF("Loading Library: " + inputRobotInterface_l.getName(), "InputRobotFactory", "loadLibraries")
            Local securedNativeLibraryInterface_l:SecuredNativeLibraryInterface = SecuredNativeLibraryInterface(inputRobotInterface_l)
            securedNativeLibraryInterface_l.load()
        End If
    End Function
End Type

