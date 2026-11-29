' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses CommonPhoneStrings Canvas

Type CanvasUtil Extends JObject
    

    Method jinit_CanvasUtil:CanvasUtil()
        Return Self
    End Method
End Type

Type CanvasUtil_S
    Global jinst:CanvasUtil_S

    Function jc:CanvasUtil_S()
        If jinst = Null Then
            jinst = New CanvasUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getKeyName:String(key:Int)
        Local commonPhoneStrings_l:CommonPhoneStrings = CommonPhoneStrings_S.getInstance()
        If key = Canvas_S.jc().UP Then
            Return commonPhoneStrings_l.UP
        ElseIf key = Canvas_S.jc().DOWN Then
            Return commonPhoneStrings_l.DOWN
        ElseIf key = Canvas_S.jc().RIGHT Then
            Return commonPhoneStrings_l.RIGHT
        ElseIf key = Canvas_S.jc().LEFT Then
            Return commonPhoneStrings_l.LEFT
        ElseIf key = Canvas_S.jc().FIRE Then
            Return commonPhoneStrings_l.FIRE
        End If
        Return "UNKNOWN KEY"
    End Function
End Type

