' Generated Code Do Not Modify
' package org.allbinary.osgi
' juses StdUtil BundleContext Exception ServiceRegistration ServiceReference NullServiceReferenceFactory ABHashtable

Type OSGIActivatorUtil Extends JObject
    

    Method jinit_OSGIActivatorUtil:OSGIActivatorUtil()
        Return Self
    End Method
End Type

Type OSGIActivatorUtil_S
    Global jinst:OSGIActivatorUtil_S

    Function jc:OSGIActivatorUtil_S()
        If jinst = Null Then
            jinst = New OSGIActivatorUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function registerAsService(bundleContext_l:BundleContext, anyType:Object, serviceName:String)
        OSGIActivatorUtil_S.registerAsService(bundleContext_l, anyType, serviceName, StdUtil_S.getInstance().createHashtable())
    End Function
    

    Function registerAsService(bundleContext_l:BundleContext, anyType:Object, serviceName:String, properties:ABHashtable)
        Local serviceRegistration_l:ServiceRegistration = bundleContext_l.registerService(serviceName, anyType, properties)
        Local serviceReference_l:ServiceReference = serviceRegistration_l.getReference()
        serviceReference_l = bundleContext_l.getServiceReference(serviceName)
        If serviceReference_l = NullServiceReferenceFactory_S.getInstance().NULL_SERVICE_REFERENCE Then
            Throw New Exception.jinit_Exception("No Such Service Reference")
        End If
    End Function
End Type

