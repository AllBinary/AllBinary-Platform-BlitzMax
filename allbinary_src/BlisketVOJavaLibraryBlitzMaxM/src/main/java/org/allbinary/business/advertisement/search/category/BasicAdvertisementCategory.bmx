' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.search.category
' juses AdvertisementCategoryInterface

Type BasicAdvertisementCategory Extends JObject Implements AdvertisementCategoryInterface
    Field categoryId_BasicAdvertisementCategory:String
    

    Method jinit_BasicAdvertisementCategory:BasicAdvertisementCategory(categoryId:String)
        Self.categoryId_BasicAdvertisementCategory = categoryId
        Return Self
    End Method
    

    Method toString:String()
        Return Self.categoryId_BasicAdvertisementCategory
    End Method
End Type

Type BasicAdvertisementCategory_S
    Global jinst:BasicAdvertisementCategory_S

    Function jc:BasicAdvertisementCategory_S()
        If jinst = Null Then
            jinst = New BasicAdvertisementCategory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

