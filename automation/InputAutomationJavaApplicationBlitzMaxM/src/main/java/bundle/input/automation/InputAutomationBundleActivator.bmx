' Generated Code Do Not Modify
' package bundle.input.automation
' juses BundleActivator InputAutomationBundleActivatorListenerInterface LogUtil CommonStrings Thread BundleContext InputAutomationNewBundleRunnable InputAutomationJFrame Exception OSGIActivatorUtil InputAutomationServiceFactory InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener InputAutomationRobotServiceConsumer InputAutomationModuleServiceConsumer

Type InputAutomationBundleActivator Extends JObject Implements BundleActivator, InputAutomationBundleActivatorListenerInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationBundleActivator()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_InputAutomationBundleActivator:InputAutomationBundleActivator()
        Self.jfields_InputAutomationBundleActivator()
        Return Self
    End Method
    

    Method start(bundleContext_l:BundleContext)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.START)
            InputAutomationBundleActivator_S.jc().bundleContext_t = bundleContext_l
            InputAutomationBundleActivator_S.jc().moduleManagementThread = New Thread.jinit_Thread(New InputAutomationNewBundleRunnable.jinit_InputAutomationNewBundleRunnable(Self))
            InputAutomationBundleActivator_S.jc().moduleManagementThread.start()
            InputAutomationJFrame_S.create(Self)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.START, e)
            Throw e
        End Try
    End Method
    

    Method registerAsService()
        OSGIActivatorUtil_S.registerAsService(Self.getBundleContext(), InputAutomationServiceFactory_S.getInstance(), "InputAutomationConfigurationModuleChangeListener".getName())
        OSGIActivatorUtil_S.registerAsService(Self.getBundleContext(), InputAutomationServiceFactory_S.getInstance(), "InputAutomationRobotChangeListener".getName())
    End Method
    

    Method useServices()
        New InputAutomationRobotServiceConsumer.jinit_InputAutomationRobotServiceConsumer(Self.getBundleContext()).process()
        New InputAutomationModuleServiceConsumer.jinit_InputAutomationModuleServiceConsumer(Self.getBundleContext()).process()
    End Method
    

    Method stop(context:BundleContext)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "stop")
        If InputAutomationJFrame_S.getInstance() <> Null Then
            InputAutomationJFrame_S.destroy()
        Else
            Self.logUtil_t.putF("Nothing to stop", Self, "stop")
        End If
    End Method
End Type

Type InputAutomationBundleActivator_S
    Global jinst:InputAutomationBundleActivator_S
    Field moduleManagementThread:Thread
    Field bundleContext_t:BundleContext

    Function jc:InputAutomationBundleActivator_S()
        If jinst = Null Then
            jinst = New InputAutomationBundleActivator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getBundleContext:BundleContext()
        Return InputAutomationBundleActivator_S.jc().bundleContext_t
    End Function
End Type

