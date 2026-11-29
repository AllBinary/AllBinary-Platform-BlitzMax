' Generated Code Do Not Modify
' package org.allbinary.bundle.logic.preloader
' juses BundleActivator LogUtil BundleContext CommonStrings Exception StdUtil ABHashtable CryptServiceFactory ServiceRegistration ServiceReference

Type AllBinaryPreloaderActivator Extends JObject Implements BundleActivator
    Field logUtil_t:LogUtil
    Field commonStrings_AllBinaryPreloaderActivator_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryPreloaderActivator()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_AllBinaryPreloaderActivator_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_AllBinaryPreloaderActivator:AllBinaryPreloaderActivator()
        Self.jfields_AllBinaryPreloaderActivator()
        Return Self
    End Method
    

    Method start(context:BundleContext)
        Try
            Self.logUtil_t.putF(Self.commonStrings_AllBinaryPreloaderActivator_t.START, Self, "start")
            AllBinaryPreloaderActivator_S.jc().context = context
            Self.registerAsService()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_AllBinaryPreloaderActivator_t.EXCEPTION, Self, "start", e)
            Throw e
        End Try
    End Method
    

    Method registerAsService()
        Local properties:ABHashtable = StdUtil_S.getInstance().createHashtable()
        Local serviceRegistration_l:ServiceRegistration = AllBinaryPreloaderActivator_S.jc().context.registerService(AllBinaryPreloaderActivator_S.jc().CRYPT_REGISTRY_NAME, New CryptServiceFactory.jinit_CryptServiceFactory(), properties)
        Local serviceReference_l:ServiceReference = serviceRegistration_l.getReference()
        serviceReference_l = AllBinaryPreloaderActivator_S.jc().context.getServiceReference(AllBinaryPreloaderActivator_S.jc().CRYPT_REGISTRY_NAME)
        If serviceReference_l = Null Then
            Throw New Exception.jinit_Exception("No Such Service Reference")
        End If
    End Method
    

    Method stop(context:BundleContext)
        Self.logUtil_t.putF(Self.commonStrings_AllBinaryPreloaderActivator_t.START, Self, "stop")
    End Method
End Type

Type AllBinaryPreloaderActivator_S
    Global jinst:AllBinaryPreloaderActivator_S
    Field context:BundleContext
    Field CRYPT_REGISTRY_NAME:String

    Function jc:AllBinaryPreloaderActivator_S()
        If jinst = Null Then
            jinst = New AllBinaryPreloaderActivator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CRYPT_REGISTRY_NAME = "bundle.abcs.logic.system.loader.CryptService"
    End Method
    

    Function getBundleContext:BundleContext()
        Return AllBinaryPreloaderActivator_S.jc().context
    End Function
End Type

