' Generated Code Do Not Modify
' package org.allbinary.osgi.service
' juses LogUtil BasicArrayListD BasicArrayList ServiceReference OSGIServiceInterface Exception BundleContext

Type OSGIServiceUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OSGIServiceUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OSGIServiceUtil:OSGIServiceUtil()
        Self.jfields_OSGIServiceUtil()
        Return Self
    End Method
    

    Method getServicesObjectVector:BasicArrayList(bundleContext_l:BundleContext, serviceReferences:ServiceReference[])
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        If serviceReferences <> Null Then
            Local size:Int = serviceReferences.Length
            Self.logUtil_t.putF("Service References: " + String(size), Self, "getServicesObjectVector")
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local serviceReference_l:ServiceReference = serviceReferences[index]
                If serviceReference_l <> Null Then
                    Local osgiServiceInterface_l:OSGIServiceInterface = OSGIServiceInterface(bundleContext_l.getService(serviceReference_l))
                    If osgiServiceInterface_l = Null Then
                        Throw New Exception.jinit_Exception("No Service For Reference")
                    End If
                    vector.add(osgiServiceInterface_l)
                End If
                    index :+ 1
                Wend
            End If
        End If
        Return vector
    End Method
End Type

Type OSGIServiceUtil_S
    Global jinst:OSGIServiceUtil_S
    Field instance:OSGIServiceUtil

    Function jc:OSGIServiceUtil_S()
        If jinst = Null Then
            jinst = New OSGIServiceUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OSGIServiceUtil.jinit_OSGIServiceUtil()
    End Method
    

    Function getInstance:OSGIServiceUtil()
        Return OSGIServiceUtil_S.jc().instance
    End Function
End Type

