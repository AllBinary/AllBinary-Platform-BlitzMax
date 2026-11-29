' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.screen
' juses StringUtil AboutPaintable Paintable NullPaintable

Type AboutPaintableFactory Extends JObject
    Field paintableArray:Paintable[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AboutPaintableFactory()
        Self.paintableArray = [Paintable(NullPaintable_S.getInstance())]
    End Method
    

    Method jinit_AboutPaintableFactory:AboutPaintableFactory()
        Self.jfields_AboutPaintableFactory()
        Local INFO:String[] = [String("Built with the"), String("AllBinary Platform"), String(StringUtil_S.getInstance().EMPTY_STRING), String("Comments or Questions:"), String("support@allbinary.com")]
        Local DEVELOPERS:String[] = [String("Developed By:"), String("Travis Berthelot")]
        Self.paintableArray = AboutPaintable_S.getInstance(INFO, DEVELOPERS).getPaintableArrayInstance()
        Return Self
    End Method
End Type

Type AboutPaintableFactory_S
    Global jinst:AboutPaintableFactory_S
    Field instance:AboutPaintableFactory

    Function jc:AboutPaintableFactory_S()
        If jinst = Null Then
            jinst = New AboutPaintableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AboutPaintableFactory.jinit_AboutPaintableFactory()
    End Method
    

    Function getInstance:AboutPaintableFactory()
        Return AboutPaintableFactory_S.jc().instance
    End Function
End Type

