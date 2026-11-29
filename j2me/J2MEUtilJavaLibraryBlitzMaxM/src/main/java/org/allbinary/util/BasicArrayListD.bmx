' Generated Code Do Not Modify
' package org.allbinary.util
' juses BasicArrayListS

Type BasicArrayListD Extends BasicArrayListS
    

    Method jinit_BasicArrayListD:BasicArrayListD()
        Self.jinit_BasicArrayListS(7)
        Return Self
    End Method
End Type

Type BasicArrayListD_S
    Global jinst:BasicArrayListD_S

    Function jc:BasicArrayListD_S()
        If jinst = Null Then
            jinst = New BasicArrayListD_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

