' Generated Code Do Not Modify
' package org.allbinary.animation.text
' juses IndexedAnimation UpdateMyFontInterface UpdateMyFontProcessor MyFontProcessor StringUtil Anchor TextChangeListener AnimationBehavior Font SWTJOGLProcessor Graphics Exception BasicArrayListD BasicArrayList

Type TextAnimation Extends IndexedAnimation Implements UpdateMyFontInterface
    Field updateMyFontProcessor_TextAnimation:MyFontProcessor
    Field myFontProcessor_t:MyFontProcessor
    Field textArrayP:String[]
    Field anchor_TextAnimation:Int
    Field fontHeight_TextAnimation:Int
    Field offsetY_TextAnimation:Int
    Field textChangeListener_TextAnimation_t:TextChangeListener

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TextAnimation()
        Self.updateMyFontProcessor_TextAnimation = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_t = Self.updateMyFontProcessor_TextAnimation
        Self.textArrayP = StringUtil_S.getInstance().ONE_EMPTY_STRING_ARRAY
        Self.anchor_TextAnimation = Anchor_S.jc().TOP_LEFT
        Self.fontHeight_TextAnimation = 0
        Self.offsetY_TextAnimation = 0
        Self.textChangeListener_TextAnimation_t = TextChangeListener_S.getInstance()
    End Method
    

    Method jinit_TextAnimation:TextAnimation(text:String, animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Self.jfields_TextAnimation()
        Self.setText(text)
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.fontHeight_TextAnimation = font_l.getHeight()
        Local adjustedFontHeight:Int = JR.d2i(-(Double(Self.fontHeight_TextAnimation) * 2.00:Double))
        Self.offsetY_TextAnimation = JR.iifI(SWTJOGLProcessor_S.getInstance().isJOGL(), adjustedFontHeight, 0)
        Self.textChangeListener_TextAnimation_t.onMeasure()
        Self.textChangeListener_TextAnimation_t = TextChangeListener_S.getInstance()
        Self.myFontProcessor_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method nextFrame()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.myFontProcessor_t.process(graphics_l)
        Self.paintXYNoUpdate(graphics_l, x, y)
    End Method
    

    Method paintXYNoUpdate(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN77414:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN77414, Self.getColor())
        Local size:Int = Self.textArrayP.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            graphics_l.drawString(Self.textArrayP[index], x, (y + Self.offsetY_TextAnimation) + (index * Self.fontHeight_TextAnimation), Self.anchor_TextAnimation)
                index :+ 1
            Wend
        End If
    End Method
    

    Method setTextWithOnMeasure(text:String, textChangeListener_l:TextChangeListener)
        Self.setText(text)
        Self.textChangeListener_TextAnimation_t = textChangeListener_l
    End Method
    

    Method setText(text:String)
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        If (text).Length > 0 Then
            Local index:Int = 0
            Local startIndex:Int = 0
            Local endIndex:Int = 0
            #jl2
            While index >= 0
                startIndex = index
                index = JR.indexOf(text, Chr(10), startIndex)
                endIndex = index
                If index < 0 Then
                    endIndex = (text).Length
                End If
                list.add((text)[startIndex..endIndex])
                If index < 0 Then
                    Exit jl2
                End If
                index :+ 1
            Wend
        End If
        If list.size() > 0 Then
            Local textArray:String[] = New String[list.size()]
            Local size:Int = list.size()
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < size
                textArray[index] = String(list.get(index))
                    index :+ 1
                Wend
            End If
            Self.textArrayP = textArray
        Else
            Self.textArrayP = StringUtil_S.getInstance().ONE_EMPTY_STRING_ARRAY
        End If
        Self.myFontProcessor_t = Self.updateMyFontProcessor_TextAnimation
    End Method
    

    Method getTextArray:String[]()
        Return Self.textArrayP
    End Method
    

    Method getFontHeight:Int()
        Return Self.fontHeight_TextAnimation
    End Method
End Type

Type TextAnimation_S
    Global jinst:TextAnimation_S

    Function jc:TextAnimation_S()
        If jinst = Null Then
            jinst = New TextAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

