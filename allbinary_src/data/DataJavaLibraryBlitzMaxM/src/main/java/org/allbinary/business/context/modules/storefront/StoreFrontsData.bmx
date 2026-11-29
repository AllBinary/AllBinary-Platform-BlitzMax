' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront
' juses

Type StoreFrontsData Extends JObject
    Field TYPE_:String
    Field RETAIL:String
    Field SUBSCRIPTION:String
    Field AUCTION:String
    Field NEWS:String
    Field BLOG:String
    Field FORUM:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontsData()
        Self.TYPE_ = "STOREFRONTS_TYPE"
        Self.RETAIL = "STOREFRONTS_RETAIL"
        Self.SUBSCRIPTION = "STOREFRONTS_SUBSCRIPTION"
        Self.AUCTION = "STOREFRONTS_AUCTION"
        Self.NEWS = "STOREFRONTS_NEWS"
        Self.BLOG = "STOREFRONTS_BLOG"
        Self.FORUM = "STOREFRONTS_FORUM"
    End Method

    Method jinit_StoreFrontsData:StoreFrontsData()
        Self.jfields_StoreFrontsData()
        Return Self
    End Method
End Type

Type StoreFrontsData_S
    Global jinst:StoreFrontsData_S
    Field instance:StoreFrontsData

    Function jc:StoreFrontsData_S()
        If jinst = Null Then
            jinst = New StoreFrontsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreFrontsData.jinit_StoreFrontsData()
    End Method
    

    Function getInstance:StoreFrontsData()
        Return StoreFrontsData_S.jc().instance
    End Function
End Type

