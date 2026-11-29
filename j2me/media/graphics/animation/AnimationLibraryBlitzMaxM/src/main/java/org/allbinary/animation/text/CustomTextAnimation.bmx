' Generated Code Do Not Modify
' package org.allbinary.animation.text
' juses TextAnimation TextInterface FontDebugFactory Font StringUtil AnimationBehavior Graphics RuntimeException TextChangeListener

Type CustomTextAnimation Extends TextAnimation Implements TextInterface
    Field fontDebugFactory_t:FontDebugFactory
    Field fontSize:Int
    Field font_t:Font
    Field lastText_CustomTextAnimation:String
    Field hasChanged:Int
    Field textWidth_CustomTextAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomTextAnimation()
        Self.fontDebugFactory_t = FontDebugFactory_S.getInstance()
        Self.lastText_CustomTextAnimation = StringUtil_S.getInstance().INIT_STRING
        Self.hasChanged = True
    End Method
    

    Method jinit_CustomTextAnimation:CustomTextAnimation(text:String, fontSize:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_TextAnimation(text, animationBehavior_l)
        Self.jfields_CustomTextAnimation()
        Self.fontSize = fontSize
        Self.font_t = Font_S.getFont(Font_S.jc().FACE_SYSTEM, Font_S.jc().STYLE_PLAIN, fontSize)
        Return Self
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.myFontProcessor_t.process(graphics_l)
        Local existingFont:Font = graphics_l.getFont()
        Self.fontDebugFactory_t.setFont(Self.font_t, graphics_l)
        Super.paintXYNoUpdate(graphics_l, x, y)
        Self.fontDebugFactory_t.setFont(existingFont, graphics_l)
    End Method
    

    Method setScale(scaleX:Float, scaleY:Float)
        If scaleX <> scaleY Then
            Throw New RuntimeException.jinit_RuntimeException()
        End If
        Self.hasChanged = True
        Self.font_t = Font_S.getFont(Font_S.jc().FACE_SYSTEM, Font_S.jc().STYLE_PLAIN, JR.d2i((Float(Self.fontSize) * scaleX)))
    End Method
    

    Method setTextWithOnMeasure(text:String, textChangeListener_l:TextChangeListener)
        Super.setTextWithOnMeasure(text, textChangeListener_l)
    End Method
    

    Method setText(text:String)
        If Self.lastText_CustomTextAnimation <> text Then
            Self.hasChanged = True
            Self.lastText_CustomTextAnimation = text
            Super.setText(text)
        End If
    End Method
    

    Method getText:String()
        Return Self.lastText_CustomTextAnimation
    End Method
    

    Method getWidth:Int()
        If Self.hasChanged Then
            Self.textWidth_CustomTextAnimation = Self.font_t.stringWidth(Self.textArrayP[0])
            Self.hasChanged = False
        End If
        Return Self.textWidth_CustomTextAnimation
    End Method
    

    Method getFontHeight:Int()
        Return Self.font_t.getHeight()
    End Method
End Type

Type CustomTextAnimation_S
    Global jinst:CustomTextAnimation_S

    Function jc:CustomTextAnimation_S()
        If jinst = Null Then
            jinst = New CustomTextAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

