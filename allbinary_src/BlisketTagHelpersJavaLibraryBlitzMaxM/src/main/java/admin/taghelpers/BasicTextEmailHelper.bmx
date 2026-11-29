' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelper ServiceClientInformationInterfaceFactory AbeClientInformationInterface HashMap PageContext Exception AdminEmailInfo BasicEmailInfo EmailInfo AdminUserEmailEventHandlerSingletons UserEmailEventNameData UserEmailEventHandler

Type BasicTextEmailHelper Extends TagHelper
    Field abeClientInformation_BasicTextEmailHelper:AbeClientInformationInterface
    Field hashMap_BasicTextEmailHelper_t:HashMap
    Field pageContext_BasicTextEmailHelper_t:PageContext

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicTextEmailHelper()
        Self.abeClientInformation_BasicTextEmailHelper = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_BasicTextEmailHelper:BasicTextEmailHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Self.jfields_BasicTextEmailHelper()
        Self.pageContext_BasicTextEmailHelper_t = pageContext_l
        Self.hashMap_BasicTextEmailHelper_t = hashMap_l
        Return Self
    End Method
    

    Method send()
        Local adminEmailSubject:String = String(Self.hashMap_BasicTextEmailHelper_t.get("Subject"))
        Local adminEmailTextBody:String = String(Self.hashMap_BasicTextEmailHelper_t.get("Body"))
        Local adminBasicEmailInfo:BasicEmailInfo = BasicEmailInfo(New AdminEmailInfo.jinit_AdminEmailInfo(adminEmailSubject, adminEmailTextBody))
        Local adminEmailInfo_l:EmailInfo = New EmailInfo.jinit_EmailInfo(adminBasicEmailInfo)
        Local adminUserEmailEventHandler:UserEmailEventHandler = AdminUserEmailEventHandlerSingletons_S.getInstance().getInstance(Self.abeClientInformation_BasicTextEmailHelper, UserEmailEventNameData_S.jc().INSTALLER)
        adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData_S.jc().INSTALLER, adminEmailInfo_l)
    End Method
End Type

Type BasicTextEmailHelper_S
    Global jinst:BasicTextEmailHelper_S

    Function jc:BasicTextEmailHelper_S()
        If jinst = Null Then
            jinst = New BasicTextEmailHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

