' Generated Code Do Not Modify
' package org.allbinary.media
' juses AllBinaryVibrationME UpdateMyFontInterface DisplayInfoSingleton TimeDelayHelper JInteger UpdateMyFontProcessor MyFontProcessor Anchor Font Graphics

Type AllBinaryVisualDebugVibration Extends AllBinaryVibrationME Implements UpdateMyFontInterface
    Field displayInfoSingleton_AllBinaryVisualDebugVibration_t:DisplayInfoSingleton
    Field timeDelayHelper_AllBinaryVisualDebugVibration_t:TimeDelayHelper
    Field VIBRATING_AllBinaryVisualDebugVibration:String
    Field myFontProcessor_AllBinaryVisualDebugVibration_t:MyFontProcessor
    Field anchor_AllBinaryVisualDebugVibration:Int
    Field width_AllBinaryVisualDebugVibration:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryVisualDebugVibration()
        Self.displayInfoSingleton_AllBinaryVisualDebugVibration_t = DisplayInfoSingleton_S.getInstance()
        Self.timeDelayHelper_AllBinaryVisualDebugVibration_t = New TimeDelayHelper.jinit_TimeDelayHelper(JInteger_S.jc().MAX_VALUE)
        Self.VIBRATING_AllBinaryVisualDebugVibration = "Vibrating"
        Self.myFontProcessor_AllBinaryVisualDebugVibration_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.anchor_AllBinaryVisualDebugVibration = Anchor_S.jc().TOP_LEFT
    End Method

    Method jinit_AllBinaryVisualDebugVibration:AllBinaryVisualDebugVibration()
        Self.jinit_AllBinaryVibrationME()
        Self.jfields_AllBinaryVisualDebugVibration()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.width_AllBinaryVisualDebugVibration = font_l.stringWidth(Self.VIBRATING_AllBinaryVisualDebugVibration)
        Self.myFontProcessor_AllBinaryVisualDebugVibration_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method vibrate(duration:Int, type_:Int, volume:Int)
        Self.timeDelayHelper_AllBinaryVisualDebugVibration_t.delay = duration
    End Method
    

    Method paint(graphics_l:Graphics)
        If Self.timeDelayHelper_AllBinaryVisualDebugVibration_t.isTimeTNT() Then
            Self.timeDelayHelper_AllBinaryVisualDebugVibration_t.delay = JInteger_S.jc().MAX_VALUE
            Self.myFontProcessor_AllBinaryVisualDebugVibration_t.process(graphics_l)
            graphics_l.drawString(Self.VIBRATING_AllBinaryVisualDebugVibration, Self.displayInfoSingleton_AllBinaryVisualDebugVibration_t.getLastHalfWidth() - (Self.width_AllBinaryVisualDebugVibration Sar 1), 0, Self.anchor_AllBinaryVisualDebugVibration)
        End If
    End Method
End Type

Type AllBinaryVisualDebugVibration_S
    Global jinst:AllBinaryVisualDebugVibration_S

    Function jc:AllBinaryVisualDebugVibration_S()
        If jinst = Null Then
            jinst = New AllBinaryVisualDebugVibration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

