' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses AndroidKeyFactory NullUtil AndroidGameKey KeyEvent

Type AndroidAPI9KeyFactory Extends AndroidKeyFactory
    

    Method jinit_AndroidAPI9KeyFactory:AndroidAPI9KeyFactory()
        Self.jinit_AndroidKeyFactory()
        Self.KEYCODE_BUTTON_L1 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_L1, "BUTTON L1")
        Self.KEYCODE_BUTTON_R1 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_R1, "BUTTON R1")
        Self.KEYCODE_BUTTON_THUMBR = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_THUMBR, "BUTTON THUMBR")
        Self.KEYCODE_BUTTON_THUMBL = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_THUMBL, "BUTTON THUMBL")
        Self.KEYCODE_BUTTON_START = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_START, "BUTTON START")
        Self.KEYCODE_BUTTON_MODE = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_MODE, "BUTTON MODE")
        Self.KEYCODE_BUTTON_B = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_B, "BUTTON B")
        Self.KEYCODE_BUTTON_A = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_A, "BUTTON A")
        Self.KEYCODE_BUTTON_X = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_X, "BUTTON X")
        Self.KEYCODE_BUTTON_Y = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_Y, "BUTTON Y")
        Self.KEYCODE_BUTTON_L2 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_L2, "BUTTON L2")
        Self.KEYCODE_BUTTON_R2 = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_R2, "BUTTON R2")
        Self.KEYCODE_BUTTON_SELECT = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_SELECT, "BUTTON SELECT")
        Self.KEYCODE_BUTTON_C = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_C, "BUTTON C")
        Self.KEYCODE_BUTTON_Z = New AndroidGameKey.jinit_AndroidGameKey(KeyEvent_S.jc().KEYCODE_BUTTON_Z, "BUTTON Z")
        Return Self
    End Method
End Type

Type AndroidAPI9KeyFactory_S
    Global jinst:AndroidAPI9KeyFactory_S
    Field instance:Object

    Function jc:AndroidAPI9KeyFactory_S()
        If jinst = Null Then
            jinst = New AndroidAPI9KeyFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:AndroidAPI9KeyFactory()
        If AndroidAPI9KeyFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            AndroidAPI9KeyFactory_S.jc().instance = New AndroidAPI9KeyFactory.jinit_AndroidAPI9KeyFactory()
        End If
        Return AndroidAPI9KeyFactory(AndroidAPI9KeyFactory_S.jc().instance)
    End Function
End Type

