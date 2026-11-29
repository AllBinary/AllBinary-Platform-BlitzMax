' Generated Code Do Not Modify
' package org.allbinary.animation.text
' juses IndexedAnimation RawKeyEventListener UpdateMyFontInterface TextInterface CustomTextBox StringUtil TextChangeListener AnimationBehavior BasicColor Font Graphics

Type CustomTextBoxIndexedAnimation Extends IndexedAnimation Implements RawKeyEventListener, UpdateMyFontInterface, TextInterface
    Field customTextBox_CustomTextBoxIndexedAnimation_t:CustomTextBox
    Field lastText_CustomTextBoxIndexedAnimation:String
    Field hasChanged:Int
    Field textChangeListener_CustomTextBoxIndexedAnimation_t:TextChangeListener

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomTextBoxIndexedAnimation()
        Self.lastText_CustomTextBoxIndexedAnimation = StringUtil_S.getInstance().INIT_STRING
        Self.hasChanged = True
        Self.textChangeListener_CustomTextBoxIndexedAnimation_t = TextChangeListener_S.getInstance()
    End Method
    

    Method jinit_CustomTextBoxIndexedAnimation:CustomTextBoxIndexedAnimation(customTextBox_l:CustomTextBox)
        Self.jinit_IndexedAnimation(AnimationBehavior_S.getInstance())
        Self.jfields_CustomTextBoxIndexedAnimation()
        Self.customTextBox_CustomTextBoxIndexedAnimation_t = customTextBox_l
        Return Self
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.customTextBox_CustomTextBoxIndexedAnimation_t.getTextFieldItem().setForegroundBasicColorP(basicColor_l)
    End Method
    

    Method setBackgroundBasicColorP(basicColor_l:BasicColor)
        Self.customTextBox_CustomTextBoxIndexedAnimation_t.getTextFieldItem().setBackgroundBasicColorP(basicColor_l)
    End Method
    

    Method setTextWithOnMeasure(text:String, textChangeListener_l:TextChangeListener)
        Self.setText(text)
        Self.textChangeListener_CustomTextBoxIndexedAnimation_t = textChangeListener_l
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.textChangeListener_CustomTextBoxIndexedAnimation_t.onMeasure()
        Self.textChangeListener_CustomTextBoxIndexedAnimation_t = TextChangeListener_S.getInstance()
    End Method
    

    Method setText(text:String)
        If Self.lastText_CustomTextBoxIndexedAnimation <> text Then
            Self.hasChanged = True
            Self.lastText_CustomTextBoxIndexedAnimation = text
            Self.customTextBox_CustomTextBoxIndexedAnimation_t.getTextFieldItem().setString(text)
        End If
    End Method
    

    Method getText:String()
        Return Self.customTextBox_CustomTextBoxIndexedAnimation_t.getTextFieldItem().getString()
    End Method
    

    Method onEventRaw(keyCode:Int, deviceId:Int, repeated:Int)
        Self.customTextBox_CustomTextBoxIndexedAnimation_t.onEventRaw(keyCode, deviceId, repeated)
    End Method
    

    Method getFontHeight:Int()
        Return Self.customTextBox_CustomTextBoxIndexedAnimation_t.getTextFieldItem().getFontHeight()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.customTextBox_CustomTextBoxIndexedAnimation_t.paintXY(graphics_l, x, y)
    End Method
    

    Method paintThreedXYZ(graphics_l:Graphics, x:Int, y:Int, z:Int)
    End Method
    

    Method getWidth:Int()
        Return Super.getWidth()
    End Method
End Type

Type CustomTextBoxIndexedAnimation_S
    Global jinst:CustomTextBoxIndexedAnimation_S

    Function jc:CustomTextBoxIndexedAnimation_S()
        If jinst = Null Then
            jinst = New CustomTextBoxIndexedAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

