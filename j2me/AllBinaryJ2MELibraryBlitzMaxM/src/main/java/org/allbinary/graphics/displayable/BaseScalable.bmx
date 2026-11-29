' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable
' juses ScalableListener

Type BaseScalable Extends JObject Implements ScalableListener

    Method jinit_BaseScalable:BaseScalable()
        Return Self
    End Method
    

    Method getRatio:Float(ratio:Float)
        Return 1.0:Float
    End Method
    

    Method getLeft:Int(xOffset:Int)
        Return -1
    End Method
    

    Method getTop:Int(yOffset:Int)
        Return -1
    End Method
    

    Method scale(ratio:Float)
    End Method
End Type

Type BaseScalable_S
    Global jinst:BaseScalable_S

    Function jc:BaseScalable_S()
        If jinst = Null Then
            jinst = New BaseScalable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

