' Generated Code Do Not Modify
' package org.allbinary.osgi.service
' juses LogUtil CommonStrings OSGIServiceUtil BundleContext OSGIServiceVisitorInterface BasicArrayList OSGIServiceInterface Exception ServiceReference

Type InputAutomationServiceConsumer Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field osgiServiceUtil_t:OSGIServiceUtil
    Field registryName_InputAutomationServiceConsumer:String
    Field bundleContext_InputAutomationServiceConsumer_t:BundleContext
    Field osgiServiceVisitorInterface_InputAutomationServiceConsumer_t:OSGIServiceVisitorInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationServiceConsumer()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.osgiServiceUtil_t = OSGIServiceUtil_S.getInstance()
    End Method
    

    Method jinit_InputAutomationServiceConsumer:InputAutomationServiceConsumer(registryName:String, bundleContext_l:BundleContext, osgiServiceVisitorInterface_l:OSGIServiceVisitorInterface)
        Self.jfields_InputAutomationServiceConsumer()
        Self.setRegistryName(registryName)
        Self.setBundleContext(bundleContext_l)
        Self.setOsgiServiceVisitorInterface(osgiServiceVisitorInterface_l)
        Return Self
    End Method
    

    Method process()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.PROCESS)
        Local vector:BasicArrayList = Self.osgiServiceUtil_t.getServicesObjectVector(Self.getBundleContext(), Self.getServiceReferences())
        Self.logUtil_t.putF(("Processing " + String(vector.size())) + " Services", Self, Self.commonStrings_t.PROCESS)
        Local size:Int = vector.size()
        Local osgiServiceInterface_l:OSGIServiceInterface
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            osgiServiceInterface_l = OSGIServiceInterface(vector.get(index))
            If (Not Self.getOsgiServiceVisitorInterface().visit(osgiServiceInterface_l)) Then
                Throw New Exception.jinit_Exception("Unable to process service: " + JR.str(osgiServiceInterface_l))
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method getServiceReferences:ServiceReference[]()
        Return Self.getBundleContext().getServiceReferences(Self.getRegistryName(), "")
    End Method
    

    Method getBundleContext:BundleContext()
        Return Self.bundleContext_InputAutomationServiceConsumer_t
    End Method
    

    Method setBundleContext(aBundleContext:BundleContext)
        Self.bundleContext_InputAutomationServiceConsumer_t = aBundleContext
    End Method
    

    Method getRegistryName:String()
        Return Self.registryName_InputAutomationServiceConsumer
    End Method
    

    Method setRegistryName(registryName:String)
        Self.registryName_InputAutomationServiceConsumer = registryName
    End Method
    

    Method getOsgiServiceVisitorInterface:OSGIServiceVisitorInterface()
        Return Self.osgiServiceVisitorInterface_InputAutomationServiceConsumer_t
    End Method
    

    Method setOsgiServiceVisitorInterface(osgiServiceVisitorInterface_l:OSGIServiceVisitorInterface)
        Self.osgiServiceVisitorInterface_InputAutomationServiceConsumer_t = osgiServiceVisitorInterface_l
    End Method
End Type

Type InputAutomationServiceConsumer_S
    Global jinst:InputAutomationServiceConsumer_S

    Function jc:InputAutomationServiceConsumer_S()
        If jinst = Null Then
            jinst = New InputAutomationServiceConsumer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

