' Generated Code Do Not Modify
' package org.allbinary.game.resource
' juses Rectangle Exception

Interface RectangleResourceFactoryInterface
    Method getRectangle:Rectangle(resource:String)
    Method getRectangleArrayOfArrays:Rectangle[][](resource:String)
End Interface

Type RectangleResourceFactoryInterface_S
    Global jinst:RectangleResourceFactoryInterface_S

    Function jc:RectangleResourceFactoryInterface_S()
        If jinst = Null Then
            jinst = New RectangleResourceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

