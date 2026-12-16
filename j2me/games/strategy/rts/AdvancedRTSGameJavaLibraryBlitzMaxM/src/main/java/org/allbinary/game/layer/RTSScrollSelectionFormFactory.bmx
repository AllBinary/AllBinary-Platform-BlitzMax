' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses BasicColorFactory TouchButtonLocationHelper DisplayInfoSingleton CommonButtons Rectangle PointFactory MultipleScrollSelectionHorizontalForm FormTypeFactory ScrollSelectionForm ABCustomItem Exception

Type RTSScrollSelectionFormFactory Extends JObject

    Method jinit_RTSScrollSelectionFormFactory:RTSScrollSelectionFormFactory()
        Return Self
    End Method
End Type

Type RTSScrollSelectionFormFactory_S
    Global jinst:RTSScrollSelectionFormFactory_S

    Function jc:RTSScrollSelectionFormFactory_S()
        If jinst = Null Then
            jinst = New RTSScrollSelectionFormFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ScrollSelectionForm(formLabel:String, items:ABCustomItem[])
        Local basicColorFactory_l:BasicColorFactory = BasicColorFactory(BasicColorFactory_S.getInstance())
        Local touchButtonLocationHelper_l:TouchButtonLocationHelper = New TouchButtonLocationHelper.jinit_TouchButtonLocationHelper()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton(DisplayInfoSingleton_S.getInstance())
        Local menuX:Int = CommonButtons_S.getInstance().STANDARD_BUTTON_SIZE + touchButtonLocationHelper_l.getColumnsRemainderHalf()
        Local width:Int = displayInfo.getLastWidth() - (menuX * 2)
        Local menuRectangle:Rectangle = New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().createXY(menuX, 16), width, CommonButtons_S.getInstance().STANDARD_BUTTON_SIZE)
        Return MultipleScrollSelectionHorizontalForm_S.createForm_a7(formLabel, items, menuRectangle, FormTypeFactory_S.getInstance().HORIZONTAL_FORM, 0, basicColorFactory_l.BLACK, basicColorFactory_l.WHITE)
    End Function
End Type

