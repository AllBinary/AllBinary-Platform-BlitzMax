' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.tax.modules
' juses JFloat StreetAddress StoreFrontInterface Exception JBoolean

Interface TaxModuleInterface
    Method getTaxRate:JFloat(streetAddress_l:StreetAddress, storeFrontInterface_l:StoreFrontInterface)
    Method isValid:JBoolean(streetAddress_l:StreetAddress, storeFrontInterface_l:StoreFrontInterface)
End Interface

Type TaxModuleInterface_S
    Global jinst:TaxModuleInterface_S

    Function jc:TaxModuleInterface_S()
        If jinst = Null Then
            jinst = New TaxModuleInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

