' Generated Code Do Not Modify
' package org.allbinary.animation.text
' juses TextChangeListener

Interface TextInterface
    Method setTextWithOnMeasure(text:String, textChangeListener_l:TextChangeListener)
    Method getText:String()
    Method setText(text:String)
    Method getFontHeight:Int()
    Method getWidth:Int()
End Interface

Type TextInterface_S
    Global jinst:TextInterface_S

    Function jc:TextInterface_S()
        If jinst = Null Then
            jinst = New TextInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

