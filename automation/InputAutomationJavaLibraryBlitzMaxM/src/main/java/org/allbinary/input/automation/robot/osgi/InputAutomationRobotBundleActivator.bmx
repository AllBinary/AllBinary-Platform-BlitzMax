' Generated Code Do Not Modify
' package org.allbinary.input.automation.robot.osgi
' juses BundleActivator LogUtil CommonStrings InputRobotInterface ServiceFactory Exception RuntimeException OSGIActivatorUtil InputAutomationRobotServiceInterface BundleContext InputAutomationRobotChangeListener ServiceReference InputAutomationRobotUtil InputAutomationRobotChangeEvent

Type InputAutomationRobotBundleActivator Extends JObject Implements BundleActivator
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field inputRobotInterface_InputAutomationRobotBundleActivator:InputRobotInterface[]
    Field serviceFactory_InputAutomationRobotBundleActivator_t:ServiceFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationRobotBundleActivator()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_InputAutomationRobotBundleActivator:InputAutomationRobotBundleActivator()
        Self.jfields_InputAutomationRobotBundleActivator()
        Self.init()
        Return Self
    End Method
    

    Method init()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method registerAsService(bundleContext_l:BundleContext)
        OSGIActivatorUtil_S.registerAsService(bundleContext_l, Self.getServiceFactory(), "InputAutomationRobotServiceInterface".getName())
    End Method
    

    Method getInputAutomationRobotChangeListener:InputAutomationRobotChangeListener(context:BundleContext)
        Local serviceReference_l:ServiceReference = context.getServiceReference("InputAutomationRobotChangeListener".getName())
        If serviceReference_l <> Null Then
            Local inputAutomationRobotChangeListener_l:InputAutomationRobotChangeListener = InputAutomationRobotChangeListener(context.getService(serviceReference_l))
            If inputAutomationRobotChangeListener_l = Null Then
                Throw New Exception.jinit_Exception("No Service For ServiceReference")
            End If
            Return inputAutomationRobotChangeListener_l
        Else
            Self.logUtil_t.putF("No ServiceReference: " + "InputAutomationRobotChangeListener".getName(), Self, "getInputAutomationRobotChangeListener")
            Return Null
        End If
        Return Null
    End Method
    

    Method addRobots(context:BundleContext)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "addRobots")
            Local inputAutomationRobotChangeListener_l:InputAutomationRobotChangeListener = Self.getInputAutomationRobotChangeListener(context)
            If inputAutomationRobotChangeListener_l <> Null Then
                If 1 Then
                    Local index:Int = 0
                    #jl1
                    While index < Self.getInputRobotInterface().Length
                    Local inputAutomationRobotChangeEvent_l:InputAutomationRobotChangeEvent = InputAutomationRobotUtil_S.getChangeEvent(Self.getInputRobotInterface()[index])
                    inputAutomationRobotChangeListener_l.onAdd(inputAutomationRobotChangeEvent_l)
                        index :+ 1
                    Wend
                End If
            End If
        Catch e:Exception
            Self.logUtil_t.putF(Self.commonStrings_t.EXCEPTION, Self, "addModules")
        End Try
    End Method
    

    Method removeRobots(context:BundleContext)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "removeRobots")
            Local inputAutomationRobotChangeListener_l:InputAutomationRobotChangeListener = Self.getInputAutomationRobotChangeListener(context)
            If inputAutomationRobotChangeListener_l <> Null Then
                If 1 Then
                    Local index:Int = 0
                    #jl2
                    While index < Self.getInputRobotInterface().Length
                    Local inputAutomationRobotChangeEvent_l:InputAutomationRobotChangeEvent = InputAutomationRobotUtil_S.getChangeEvent(Self.getInputRobotInterface()[index])
                    inputAutomationRobotChangeListener_l.onRemove(inputAutomationRobotChangeEvent_l)
                        index :+ 1
                    Wend
                End If
            End If
        Catch e:Exception
            Self.logUtil_t.putF(Self.commonStrings_t.EXCEPTION, Self, "removeRobots")
        End Try
    End Method
    

    Method start(context:BundleContext)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.START)
        Self.addRobots(context)
        Self.registerAsService(context)
    End Method
    

    Method stop(context:BundleContext)
        Self.logUtil_t.putF("Stop", Self, Self.commonStrings_t.START)
        Self.removeRobots(context)
    End Method
    

    Method getServiceFactory:Object()
        Return Self.serviceFactory_InputAutomationRobotBundleActivator_t
    End Method
    

    Method setServiceFactory(serviceObject:ServiceFactory)
        Self.serviceFactory_InputAutomationRobotBundleActivator_t = serviceObject
    End Method
    

    Method getInputRobotInterface:InputRobotInterface[]()
        Return Self.inputRobotInterface_InputAutomationRobotBundleActivator
    End Method
    

    Method setInputRobotInterface(inputRobotInterface_l:InputRobotInterface[])
        Self.inputRobotInterface_InputAutomationRobotBundleActivator = inputRobotInterface_l
    End Method
End Type

Type InputAutomationRobotBundleActivator_S
    Global jinst:InputAutomationRobotBundleActivator_S

    Function jc:InputAutomationRobotBundleActivator_S()
        If jinst = Null Then
            jinst = New InputAutomationRobotBundleActivator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

