' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable
' juses

Interface ScalableListener
    Method getRatio:Float(ratio:Float)
    Method getLeft:Int(xOffset:Int)
    Method getTop:Int(yOffset:Int)
    Method scale(ratio:Float)
End Interface

Type ScalableListener_S
    Global jinst:ScalableListener_S

    Function jc:ScalableListener_S()
        If jinst = Null Then
            jinst = New ScalableListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

