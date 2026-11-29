' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.osgi
' juses BundleActivator LogUtil CommonStrings InputAutomationModuleFactoryInterface ServiceFactory Exception RuntimeException InputAutomationConfigurationModuleChangeListener ServiceReference BundleContext InputAutomationConfigurationUtil InputAutomationConfigurationModuleChangeEvent OSGIActivatorUtil InputAutomationModuleServiceInterface

Type InputAutomationModuleBundleActivator Extends JObject Implements BundleActivator
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field inputAutomationModuleInterface_InputAutomationModuleBundleActivator:InputAutomationModuleFactoryInterface[]
    Field serviceFactory_InputAutomationModuleBundleActivator_t:ServiceFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationModuleBundleActivator()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_InputAutomationModuleBundleActivator:InputAutomationModuleBundleActivator()
        Self.jfields_InputAutomationModuleBundleActivator()
        Self.init()
        Return Self
    End Method
    

    Method init()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getInputAutomationConfigurationModuleChangeListener:InputAutomationConfigurationModuleChangeListener(context:BundleContext)
        Local serviceReference_l:ServiceReference = context.getServiceReference("InputAutomationConfigurationModuleChangeListener".getName())
        If serviceReference_l <> Null Then
            Local inputAutomationConfigurationModuleChangeListener_l:InputAutomationConfigurationModuleChangeListener = InputAutomationConfigurationModuleChangeListener(context.getService(serviceReference_l))
            If inputAutomationConfigurationModuleChangeListener_l = Null Then
                Throw New Exception.jinit_Exception("No Service For ServiceReference")
            End If
            Return inputAutomationConfigurationModuleChangeListener_l
        Else
            Self.logUtil_t.putF("No ServiceReference: " + "InputAutomationConfigurationModuleChangeListener".getName(), Self, "addModules")
            Return Null
        End If
        Return Null
    End Method
    

    Method addModules(context:BundleContext)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "addModules")
            Local inputAutomationConfigurationModuleChangeListener_l:InputAutomationConfigurationModuleChangeListener = Self.getInputAutomationConfigurationModuleChangeListener(context)
            If inputAutomationConfigurationModuleChangeListener_l <> Null Then
                If 1 Then
                    Local index:Int = 0
                    #jl1
                    While index < Self.getInputAutomationModuleInterface().Length
                    Local inputAutomationConfigurationModuleChangeEvent_l:InputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil_S.getChangeEvent(Self.getInputAutomationModuleInterface()[index])
                    inputAutomationConfigurationModuleChangeListener_l.onAdd(inputAutomationConfigurationModuleChangeEvent_l)
                        index :+ 1
                    Wend
                End If
            End If
        Catch e:Exception
            Self.logUtil_t.putF(Self.commonStrings_t.EXCEPTION, Self, "addModules")
        End Try
    End Method
    

    Method registerAsService(bundleContext_l:BundleContext)
        OSGIActivatorUtil_S.registerAsService(bundleContext_l, Self.getServiceFactory(), "InputAutomationModuleServiceInterface".getName())
    End Method
    

    Method removeModules(context:BundleContext)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "removeModules")
            Local inputAutomationConfigurationModuleChangeListener_l:InputAutomationConfigurationModuleChangeListener = Self.getInputAutomationConfigurationModuleChangeListener(context)
            If inputAutomationConfigurationModuleChangeListener_l <> Null Then
                If 1 Then
                    Local index:Int = 0
                    #jl2
                    While index < Self.getInputAutomationModuleInterface().Length
                    Local inputAutomationConfigurationModuleChangeEvent_l:InputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil_S.getChangeEvent(Self.getInputAutomationModuleInterface()[index])
                    inputAutomationConfigurationModuleChangeListener_l.onRemove(inputAutomationConfigurationModuleChangeEvent_l)
                        index :+ 1
                    Wend
                End If
            End If
        Catch e:Exception
            Self.logUtil_t.putF(Self.commonStrings_t.EXCEPTION, Self, "removeModules")
        End Try
    End Method
    

    Method start(context:BundleContext)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.START)
        Self.addModules(context)
        Self.registerAsService(context)
    End Method
    

    Method stop(context:BundleContext)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "stop")
        Self.removeModules(context)
    End Method
    

    Method getInputAutomationModuleInterface:InputAutomationModuleFactoryInterface[]()
        Return Self.inputAutomationModuleInterface_InputAutomationModuleBundleActivator
    End Method
    

    Method setInputAutomationModuleInterface(inputAutomationModuleInterface:InputAutomationModuleFactoryInterface[])
        Self.inputAutomationModuleInterface_InputAutomationModuleBundleActivator = inputAutomationModuleInterface
    End Method
    

    Method getServiceFactory:Object()
        Return Self.serviceFactory_InputAutomationModuleBundleActivator_t
    End Method
    

    Method setServiceFactory(serviceObject:ServiceFactory)
        Self.serviceFactory_InputAutomationModuleBundleActivator_t = serviceObject
    End Method
End Type

Type InputAutomationModuleBundleActivator_S
    Global jinst:InputAutomationModuleBundleActivator_S

    Function jc:InputAutomationModuleBundleActivator_S()
        If jinst = Null Then
            jinst = New InputAutomationModuleBundleActivator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

