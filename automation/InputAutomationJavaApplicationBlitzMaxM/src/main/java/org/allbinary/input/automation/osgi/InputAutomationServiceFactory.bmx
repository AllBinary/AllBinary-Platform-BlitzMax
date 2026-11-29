' Generated Code Do Not Modify
' package org.allbinary.input.automation.osgi
' juses ServiceFactory LogUtil CommonStrings InputAutomationJFrame Bundle ServiceRegistration

Type InputAutomationServiceFactory Extends JObject Implements ServiceFactory
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationServiceFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_InputAutomationServiceFactory:InputAutomationServiceFactory()
        Self.jfields_InputAutomationServiceFactory()
        Return Self
    End Method
    

    Method getService:Object(bundle_l:Bundle, registration:ServiceRegistration)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getService")
        Return InputAutomationJFrame_S.getInstance()
    End Method
    

    Method ungetService(bundle_l:Bundle, registration:ServiceRegistration, service:Object)
    End Method
End Type

Type InputAutomationServiceFactory_S
    Global jinst:InputAutomationServiceFactory_S
    Field inputAutomationServiceFactory_t:InputAutomationServiceFactory

    Function jc:InputAutomationServiceFactory_S()
        If jinst = Null Then
            jinst = New InputAutomationServiceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.inputAutomationServiceFactory_t = New InputAutomationServiceFactory.jinit_InputAutomationServiceFactory()
    End Method
    

    Function getInstance:InputAutomationServiceFactory()
        Return InputAutomationServiceFactory_S.jc().inputAutomationServiceFactory_t
    End Function
End Type

