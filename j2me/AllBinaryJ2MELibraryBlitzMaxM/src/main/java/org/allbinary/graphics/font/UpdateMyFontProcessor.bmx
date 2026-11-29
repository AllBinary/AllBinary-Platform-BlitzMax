' Generated Code Do Not Modify
' package org.allbinary.graphics.font
' juses MyFontProcessor UpdateMyFontInterface Graphics

Type UpdateMyFontProcessor Extends MyFontProcessor
    Field updateMeasurementProcessor_UpdateMyFontProcessor:UpdateMyFontInterface
    

    Method jinit_UpdateMyFontProcessor:UpdateMyFontProcessor(keyValueDrawCharArray:UpdateMyFontInterface)
        Self.jinit_MyFontProcessor()
        Self.updateMeasurementProcessor_UpdateMyFontProcessor = keyValueDrawCharArray
        Return Self
    End Method
    

    Method process(graphics_l:Graphics)
        Self.updateMeasurementProcessor_UpdateMyFontProcessor.updateMeasurement(graphics_l)
    End Method
End Type

Type UpdateMyFontProcessor_S
    Global jinst:UpdateMyFontProcessor_S

    Function jc:UpdateMyFontProcessor_S()
        If jinst = Null Then
            jinst = New UpdateMyFontProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

