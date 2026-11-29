' Generated Code Do Not Modify
' package org.allbinary.midlet
' juses AllBinaryMidlet MIDlet

Type MidletFactoryInterface Extends JObject

    Method jinit_MidletFactoryInterface:MidletFactoryInterface()
        Return Self
    End Method
    

    Method getInstance:MIDlet()
        Return AllBinaryMidlet_S.getNullInstance()
    End Method
End Type

Type MidletFactoryInterface_S
    Global jinst:MidletFactoryInterface_S

    Function jc:MidletFactoryInterface_S()
        If jinst = Null Then
            jinst = New MidletFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

