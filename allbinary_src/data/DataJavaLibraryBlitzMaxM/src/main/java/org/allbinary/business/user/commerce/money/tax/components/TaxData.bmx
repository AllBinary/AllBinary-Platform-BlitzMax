' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.tax.components
' juses

Type TaxData Extends JObject
    

    Method jinit_TaxData:TaxData()
        Return Self
    End Method
End Type

Type TaxData_S
    Global jinst:TaxData_S
    Field NAME:String
    Field RATE:String

    Function jc:TaxData_S()
        If jinst = Null Then
            jinst = New TaxData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "TAX_NAME"
        Self.RATE = "TAX_RATE"
    End Method
End Type

