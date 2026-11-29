' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.product
' juses AdvertisementProductInterface TwoDimensionalConstraintInterface

Type AdvertisementProduct Extends JObject Implements AdvertisementProductInterface
    Field type__AdvertisementProduct:String
    Field link_AdvertisementProduct:String
    Field number_AdvertisementProduct:Int
    Field constraint_AdvertisementProduct:TwoDimensionalConstraintInterface
    

    Method jinit_AdvertisementProduct:AdvertisementProduct()
        Return Self
    End Method
    

    Method getType:String()
        Return Self.type__AdvertisementProduct
    End Method
    

    Method getLink:String()
        Return Self.link_AdvertisementProduct
    End Method
    

    Method getNumber:Int()
        Return Self.number_AdvertisementProduct
    End Method
    

    Method getTwoDimensionalConstraint:TwoDimensionalConstraintInterface()
        Return Self.constraint_AdvertisementProduct
    End Method
End Type

Type AdvertisementProduct_S
    Global jinst:AdvertisementProduct_S

    Function jc:AdvertisementProduct_S()
        If jinst = Null Then
            jinst = New AdvertisementProduct_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

