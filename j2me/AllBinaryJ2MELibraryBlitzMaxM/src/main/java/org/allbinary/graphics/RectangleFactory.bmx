' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses Rectangle PointFactory

Type RectangleFactory Extends JObject

    Method jinit_RectangleFactory:RectangleFactory()
        Return Self
    End Method
End Type

Type RectangleFactory_S
    Global jinst:RectangleFactory_S
    Field SINGLETON:Rectangle
    Field ARRAY_OF_ARRAYS:Rectangle[][]

    Function jc:RectangleFactory_S()
        If jinst = Null Then
            jinst = New RectangleFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, 0, 0)
        Self.ARRAY_OF_ARRAYS = RectangleFactory_S.jnewArray2_Rectangle(0, 0)
    End Method

    Function jnewArray2_Rectangle:Rectangle[][](a:Int, b:Int)
        Local result:Rectangle[][] = New Rectangle[][a]
        For Local i:Int = 0 Until a
            result[i] = New Rectangle[b]
        Next
        Return result
    End Function
End Type

