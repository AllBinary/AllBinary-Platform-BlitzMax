' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.affiliate.sales
' juses JBoolean

Type AffiliateSales Extends JObject
    

    Method jinit_AffiliateSales:AffiliateSales()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
End Type

Type AffiliateSales_S
    Global jinst:AffiliateSales_S

    Function jc:AffiliateSales_S()
        If jinst = Null Then
            jinst = New AffiliateSales_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

