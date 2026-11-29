' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.image
' juses TwoDimensionalConstraintInterface

Interface AdvertisementImageInterface
    Method getFileName:String()
    Method getUrl:String()
    Method getTwoDimensionalConstraint:TwoDimensionalConstraintInterface()
End Interface

Type AdvertisementImageInterface_S
    Global jinst:AdvertisementImageInterface_S

    Function jc:AdvertisementImageInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementImageInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

