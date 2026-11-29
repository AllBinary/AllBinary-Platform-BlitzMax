' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses ABTextItem Command BasicColor

Type CommandTextItem Extends ABTextItem
    Field command_CommandTextItem_t:Command
    

    Method jinit_CommandTextItem:CommandTextItem(command_l:Command, layout:Int, altText:String, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ABTextItem(command_l.getLabel(), layout, altText, backgroundBasicColor, foregroundBasicColor)
        Self.command_CommandTextItem_t = command_l
        Return Self
    End Method
    

    Method isFocusable:Int()
        Return True
    End Method
    

    Method getCommand:Command()
        Return Self.command_CommandTextItem_t
    End Method
End Type

Type CommandTextItem_S
    Global jinst:CommandTextItem_S

    Function jc:CommandTextItem_S()
        If jinst = Null Then
            jinst = New CommandTextItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

