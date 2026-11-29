' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses AndroidAPI9KeyFactory NullUtil AndroidGameKey KeyEvent

Type AndroidAPI12KeyFactory Extends AndroidAPI9KeyFactory
    

    Method jinit_AndroidAPI12KeyFactory:AndroidAPI12KeyFactory()
        Self.jinit_AndroidAPI9KeyFactory()
        Self.KEYCODE_BUTTON_1 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_1, "BUTTON 1")
        Self.KEYCODE_BUTTON_10 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_10, "BUTTON 10")
        Self.KEYCODE_BUTTON_11 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_11, "BUTTON 11")
        Self.KEYCODE_BUTTON_12 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_12, "BUTTON 12")
        Self.KEYCODE_BUTTON_13 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_13, "BUTTON 13")
        Self.KEYCODE_BUTTON_14 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_14, "BUTTON 14")
        Self.KEYCODE_BUTTON_15 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_15, "BUTTON 15")
        Self.KEYCODE_BUTTON_16 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_16, "BUTTON 16")
        Self.KEYCODE_BUTTON_2 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_2, "BUTTON 2")
        Self.KEYCODE_BUTTON_3 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_3, "BUTTON 3")
        Self.KEYCODE_BUTTON_4 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_4, "BUTTON 4")
        Self.KEYCODE_BUTTON_5 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_5, "BUTTON 5")
        Self.KEYCODE_BUTTON_6 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_6, "BUTTON 6")
        Self.KEYCODE_BUTTON_7 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_7, "BUTTON 7")
        Self.KEYCODE_BUTTON_8 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_8, "BUTTON 8")
        Self.KEYCODE_BUTTON_9 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_9, "BUTTON 9")
        Return Self
    End Method
End Type

Type AndroidAPI12KeyFactory_S
    Global jinst:AndroidAPI12KeyFactory_S
    Field instance12:Object

    Function jc:AndroidAPI12KeyFactory_S()
        If jinst = Null Then
            jinst = New AndroidAPI12KeyFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance12 = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getAPI12Instance:AndroidAPI12KeyFactory()
        If AndroidAPI12KeyFactory_S.jc().instance12 = NullUtil_S.getInstance().NULL_OBJECT Then
            AndroidAPI12KeyFactory_S.jc().instance12 = New AndroidAPI12KeyFactory.jinit_AndroidAPI12KeyFactory()
        End If
        Return AndroidAPI12KeyFactory(AndroidAPI12KeyFactory_S.jc().instance12)
    End Function
End Type

