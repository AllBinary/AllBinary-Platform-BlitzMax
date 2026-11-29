' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.search
' juses

Type AdvertisementSearchData Extends JObject
    Field TITLE:String
    Field PRICE:String
    Field RELEVANCY:String
    Field POPULARITY:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdvertisementSearchData()
        Self.TITLE = "AFFILIATE_TITLE"
        Self.PRICE = "AFFILIATE_PRICE"
        Self.RELEVANCY = "AFFILIATE_RELEVANCY"
        Self.POPULARITY = "AFFILIATE_POPULARITY"
    End Method
    

    Method jinit_AdvertisementSearchData:AdvertisementSearchData()
        Self.jfields_AdvertisementSearchData()
        Return Self
    End Method
End Type

Type AdvertisementSearchData_S
    Global jinst:AdvertisementSearchData_S
    Field instance:AdvertisementSearchData

    Function jc:AdvertisementSearchData_S()
        If jinst = Null Then
            jinst = New AdvertisementSearchData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AdvertisementSearchData.jinit_AdvertisementSearchData()
    End Method
    

    Function getInstance:AdvertisementSearchData()
        Return AdvertisementSearchData_S.jc().instance
    End Function
End Type

