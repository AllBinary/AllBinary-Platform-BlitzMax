' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.area
' juses DisplayInBrowserContraintsInterface TwoDimensionalConstraintInterface

Interface AdvertisementAreaConstraintsInterface
    Method getDisplayInBrowserContraints:DisplayInBrowserContraintsInterface()
    Method getTwoDimensionContraints:TwoDimensionalConstraintInterface()
End Interface

Type AdvertisementAreaConstraintsInterface_S
    Global jinst:AdvertisementAreaConstraintsInterface_S

    Function jc:AdvertisementAreaConstraintsInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementAreaConstraintsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

