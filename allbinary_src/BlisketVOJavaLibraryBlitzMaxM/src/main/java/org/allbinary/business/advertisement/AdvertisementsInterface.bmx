' Generated Code Do Not Modify
' package org.allbinary.business.advertisement
' juses AdvertisementInterface

Interface AdvertisementsInterface
    Method add(advertisementInterface_l:AdvertisementInterface)
    Method get:AdvertisementInterface(index:Int)
    Method getCurrentPageNum:Int()
    Method getErrorDescription:String()
    Method getErrorNum:String()
    Method getNumberOfPosters:Int()
    Method getNumberOfProductsInPage:Int()
    Method getStatusCode:Int()
    Method getTotalNumberOfProducts:Int()
    Method isSearchValid:Int()
    Method setCurrentPageNum(currentPageNum:Int)
    Method setErrorDescription(errorDescription:String)
    Method setErrorNum(errorNum:String)
    Method setNumberOfProductsInPage(numberOfProductsInPage:Int)
    Method setStatusCode(statusCode:Int)
    Method setTotalNumberOfProducts(totalNumberOfProducts:Int)
End Interface

Type AdvertisementsInterface_S
    Global jinst:AdvertisementsInterface_S

    Function jc:AdvertisementsInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

