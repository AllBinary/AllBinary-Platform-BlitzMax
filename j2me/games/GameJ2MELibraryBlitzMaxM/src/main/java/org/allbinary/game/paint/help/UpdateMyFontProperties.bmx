' Generated Code Do Not Modify
' package org.allbinary.game.paint.help
' juses StringUtil NullUtil

Type UpdateMyFontProperties Extends JObject
    Field actionStringArray:String[]
    Field keymappingBeginWidthArray:Int[]
    Field actionStringDeltaXArray:Int[]
    Field inputDeltaXArray:Int[][]
    Field sepArray:String[][]
    Field sepWidthArray:Int[][]
    Field charHeight:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpdateMyFontProperties()
        Self.actionStringArray = StringUtil_S.getInstance().getArrayInstance()
        Self.keymappingBeginWidthArray = NullUtil_S.getInstance().NULL_INT_ARRAY
        Self.actionStringDeltaXArray = NullUtil_S.getInstance().NULL_INT_ARRAY
        Self.inputDeltaXArray = NullUtil_S.getInstance().NULL_INT_ARRAY_ARRAY
        Self.sepArray = StringUtil_S.getInstance().ONE_EMPTY_STRING_ARRAY_OF_ARRAYS
        Self.sepWidthArray = NullUtil_S.getInstance().NULL_INT_ARRAY_ARRAY
    End Method

    Method jinit_UpdateMyFontProperties:UpdateMyFontProperties()
        Self.jfields_UpdateMyFontProperties()
        Return Self
    End Method
End Type

Type UpdateMyFontProperties_S
    Global jinst:UpdateMyFontProperties_S

    Function jc:UpdateMyFontProperties_S()
        If jinst = Null Then
            jinst = New UpdateMyFontProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

