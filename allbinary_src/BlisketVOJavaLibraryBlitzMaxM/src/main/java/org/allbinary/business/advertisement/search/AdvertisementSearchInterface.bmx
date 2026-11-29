' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.search
' juses AdvertisementWebsiteInterface AdvertisementCategoryInterface TwoDimensionalConstraintInterface PriceConstraintInterface HashMap

Interface AdvertisementSearchInterface
    Method getWebSite:AdvertisementWebsiteInterface()
    Method getCategory:AdvertisementCategoryInterface()
    Method getSizeConstraints:TwoDimensionalConstraintInterface()
    Method getPricingConstraints:PriceConstraintInterface()
    Method getPageNumber:Int()
    Method getProductsPerPage:Int()
    Method getSearchParams:HashMap()
    Method setCategory(advertisementCategoryInterface_l:AdvertisementCategoryInterface)
    Method setSizeConstraints(twoDimensionConstraintsInterface:TwoDimensionalConstraintInterface)
    Method setPricingConstraints(priceConstraintInterface_l:PriceConstraintInterface)
    Method setPageNumber(pageNumber:Int)
    Method setProductsPerPage(productsPerPage:Int)
    Method setSearchParams(columnAndKeywordHashMap:HashMap)
End Interface

Type AdvertisementSearchInterface_S
    Global jinst:AdvertisementSearchInterface_S

    Function jc:AdvertisementSearchInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementSearchInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

