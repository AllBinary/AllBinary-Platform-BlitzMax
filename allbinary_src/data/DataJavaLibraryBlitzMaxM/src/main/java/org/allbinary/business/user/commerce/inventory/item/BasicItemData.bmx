' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item
' juses

Type BasicItemData Extends JObject
    Field ITEM:String
    Field TOTAL:String
    Field ID:String
    Field NUMBER:String
    Field INBASKETS:String
    Field WEIGHT:String
    Field NEWORUSED:String
    Field SUMMARY:String
    Field DISTRIBUTOR:String
    Field IDUSEDBYDISTRIBUTOR:String
    Field PRODUCEDBY:String
    Field PRODUCTIONDATE:String
    Field STARTPRODUCTIONDATE:String
    Field DESCRIPTION:String
    Field KEYWORDS:String
    Field CATEGORY:String
    Field TYPE_:String
    Field IMAGE:String
    Field SMALLIMAGE:String
    Field MEDIUMIMAGE:String
    Field LARGEIMAGE:String
    Field PRICE:String
    Field COMMENT:String
    Field CUSTOMS:String
    Field DOWNLOADS:String
    Field GROUPS:String
    Field OPTIONS:String
    Field PERMISSIONS:String
    Field SPECIALS:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicItemData()
        Self.ITEM = "BASICITEM"
        Self.TOTAL = "BASICITEM_TOTAL"
        Self.ID = "BASICITEM_ID"
        Self.NUMBER = "BASICITEM_NUMBER"
        Self.INBASKETS = "BASICITEM_IN_BASKETS"
        Self.WEIGHT = "BASICITEM_WEIGHT"
        Self.NEWORUSED = "BASICITEM_NEW_OR_USED"
        Self.SUMMARY = "BASICITEM_SUMMARY"
        Self.DISTRIBUTOR = "BASICITEM_DISTRIBUTOR"
        Self.IDUSEDBYDISTRIBUTOR = "BASICITEM_IDUSEDBYDISTRIBUTOR"
        Self.PRODUCEDBY = "BASICITEM_PRODUCEDBY"
        Self.PRODUCTIONDATE = "BASICITEM_PRODUCTIONDATE"
        Self.STARTPRODUCTIONDATE = "BASICITEM_STARTPRODUCTIONDATE"
        Self.DESCRIPTION = "BASICITEM_DESCRIPTION"
        Self.KEYWORDS = "BASICITEM_KEYWORDS"
        Self.CATEGORY = "BASICITEM_CATEGORY"
        Self.TYPE_ = "BASICITEM_TYPE"
        Self.IMAGE = "BASICITEM_IMG"
        Self.SMALLIMAGE = "BASICITEM_SMALL_IMG"
        Self.MEDIUMIMAGE = "BASICITEM_MEDIUM_IMG"
        Self.LARGEIMAGE = "BASICITEM_LARGE_IMG"
        Self.PRICE = "BASICITEM_PRICE"
        Self.COMMENT = "BASICITEM_COMMENT"
        Self.CUSTOMS = "BASICITEM_CUSTOMS"
        Self.DOWNLOADS = "BASICITEM_DOWNLOADS"
        Self.GROUPS = "BASICITEM_GROUPS"
        Self.OPTIONS = "BASICITEM_OPTIONS"
        Self.PERMISSIONS = "BASICITEM_PERMISSIONS"
        Self.SPECIALS = "BASICITEM_SPECIALS"
    End Method

    Method jinit_BasicItemData:BasicItemData()
        Self.jfields_BasicItemData()
        Return Self
    End Method
End Type

Type BasicItemData_S
    Global jinst:BasicItemData_S
    Field instance:BasicItemData

    Function jc:BasicItemData_S()
        If jinst = Null Then
            jinst = New BasicItemData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicItemData.jinit_BasicItemData()
    End Method
    

    Function getInstance:BasicItemData()
        Return BasicItemData_S.jc().instance
    End Function
End Type

