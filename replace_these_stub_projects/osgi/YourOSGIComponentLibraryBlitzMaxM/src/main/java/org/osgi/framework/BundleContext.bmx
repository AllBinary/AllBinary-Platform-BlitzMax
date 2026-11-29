' Generated Code Do Not Modify
' package org.osgi.framework
' juses Bundle BundleException ServiceRegistration Dictionary ServiceReference InvalidSyntaxException

Interface BundleContext
    Method getBundles:Bundle[]()
    Method installBundle:Bundle(location:String)
    Method registerService:ServiceRegistration(clazz:String, service:Object, properties:Dictionary)
    Method getService:Object(reference:ServiceReference)
    Method getServiceReferences:ServiceReference[](clazz:String, filter:String)
    Method getServiceReference:ServiceReference(clazz:String)
End Interface

Type BundleContext_S
    Global jinst:BundleContext_S

    Function jc:BundleContext_S()
        If jinst = Null Then
            jinst = New BundleContext_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

