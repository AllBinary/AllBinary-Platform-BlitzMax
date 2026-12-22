' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses GameCommandCanvas RawKeyEventListener ABTextFieldItem StringUtil TextItemVisitor CommandListener Font BasicColor Exception InputFactory StringMaker CommonSeps PlatformKeyFactory Input J2MEUtil Graphics

Type CustomTextBox Extends GameCommandCanvas Implements RawKeyEventListener
    Field textFieldItem_CustomTextBox:ABTextFieldItem
    Field inputFactory_CustomTextBox_t:InputFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomTextBox()
        Self.inputFactory_CustomTextBox_t = InputFactory_S.getInstance()
    End Method
    

    Method jinit_CustomTextBox:CustomTextBox(cmdListener:CommandListener, label:String, text:String, maxSize:Int, constraints:Int, font_l:Font, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_GameCommandCanvas(cmdListener, label, backgroundBasicColor, foregroundBasicColor)
        Self.jfields_CustomTextBox()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local textFieldItem:ABTextFieldItem = New ABTextFieldItem.jinit_ABTextFieldItem(Self, New TextItemVisitor.jinit_TextItemVisitor(), stringUtil_l.EMPTY_STRING, stringUtil_l.EMPTY_STRING, maxSize, 0, stringUtil_l.EMPTY_STRING, font_l, backgroundBasicColor, foregroundBasicColor)
        textFieldItem.setString(text)
        Self.textFieldItem_CustomTextBox = textFieldItem
        Self.setTitle(label)
        Return Self
    End Method
    

    Method submit()
    End Method
    

    Method onEventRaw(keyCode:Int, deviceId:Int, repeated:Int)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonStrings_t.START).appendint(keyCode).toString(), Self, "onEvent")
        Self.keyPressedByDevice(keyCode, deviceId)
    End Method
    

    Method keyPressed(keyCode:Int)
        Self.keyPressedByDevice(keyCode, 0)
    End Method
    

    Method keyReleased(keyCode:Int)
        Self.keyReleasedByDevice(keyCode, 0)
    End Method
    

    Method keyRepeated(keyCode:Int)
        Self.keyRepeatedByDevice(keyCode, 0)
    End Method
    

    Method keyPressedByDevice(keyCode:Int, deviceId:Int)
        Try
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonSeps_S.getInstance().SPACE).appendint(keyCode).toString(), Self, Self.gameInputStrings_t.KEY_PRESSED)
            Local platformKeyFactory_l:PlatformKeyFactory = PlatformKeyFactory_S.getInstance()
            Local input_l:Input = Self.inputFactory_CustomTextBox_t.getInstanceById(keyCode)
            If platformKeyFactory_l.isSubmission(input_l) Then
                Self.submit()
            Else
                Self.textFieldItem_CustomTextBox.keyPressed(keyCode)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.gameInputStrings_t.KEY_PRESSED, e)
        End Try
    End Method
    

    Method keyReleasedByDevice(keyCode:Int, deviceId:Int)
    End Method
    

    Method paint(graphics_l:Graphics)
        graphics_l.setColor(Self.backgroundColor)
        Local jhaN85264:Int = Self.displayInfo.getLastWidth(); graphics_l.fillRect(0, 0, jhaN85264, Self.displayInfo.getLastHeight())
        graphics_l.setColor(Self.foregroundColor)
        If (Not J2MEUtil_S.isJ2ME()) Then
            graphics_l.drawString(Self.getTitle(), 8, 1, 0)
        End If
        Self.paintXY(graphics_l, 8, graphics_l.getFont().getHeight() + 2)
        Super.paint(graphics_l)
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.textFieldItem_CustomTextBox.paintXY(graphics_l, x, y)
    End Method
    

    Method getTextFieldItem:ABTextFieldItem()
        Return Self.textFieldItem_CustomTextBox
    End Method
End Type

Type CustomTextBox_S
    Global jinst:CustomTextBox_S

    Function jc:CustomTextBox_S()
        If jinst = Null Then
            jinst = New CustomTextBox_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

