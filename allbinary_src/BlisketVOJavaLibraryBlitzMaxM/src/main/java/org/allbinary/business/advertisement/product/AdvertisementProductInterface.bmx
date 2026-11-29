' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.product
' juses TwoDimensionalConstraintInterface

Interface AdvertisementProductInterface
    Method getType:String()
    Method getLink:String()
    Method getNumber:Int()
    Method getTwoDimensionalConstraint:TwoDimensionalConstraintInterface()
End Interface

Type AdvertisementProductInterface_S
    Global jinst:AdvertisementProductInterface_S

    Function jc:AdvertisementProductInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementProductInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

