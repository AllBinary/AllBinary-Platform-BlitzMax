' Generated Code Do Not Modify
' package org.allbinary.game.layer.identification
' juses ABCustomItem Group Exception

Interface GroupItemArrayFactoryInterface
    Method getInstance:ABCustomItem[](groupInterface:Group)
End Interface

Type GroupItemArrayFactoryInterface_S
    Global jinst:GroupItemArrayFactoryInterface_S

    Function jc:GroupItemArrayFactoryInterface_S()
        If jinst = Null Then
            jinst = New GroupItemArrayFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

