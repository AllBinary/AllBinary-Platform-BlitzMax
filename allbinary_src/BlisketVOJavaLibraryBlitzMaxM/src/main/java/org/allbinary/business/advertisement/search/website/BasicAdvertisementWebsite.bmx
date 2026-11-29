' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.search.website
' juses AdvertisementWebsiteInterface

Type BasicAdvertisementWebsite Extends JObject Implements AdvertisementWebsiteInterface
    Field websiteId_BasicAdvertisementWebsite:String
    

    Method jinit_BasicAdvertisementWebsite:BasicAdvertisementWebsite(websiteId:String)
        Self.websiteId_BasicAdvertisementWebsite = websiteId
        Return Self
    End Method
    

    Method toString:String()
        Return Self.websiteId_BasicAdvertisementWebsite
    End Method
End Type

Type BasicAdvertisementWebsite_S
    Global jinst:BasicAdvertisementWebsite_S

    Function jc:BasicAdvertisementWebsite_S()
        If jinst = Null Then
            jinst = New BasicAdvertisementWebsite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

