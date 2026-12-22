' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses SelectionHudPaintable BasicArrayListD BasicArrayList NullUtil StringUtil BasicColorFactory Font Graphics RTSLayer CommonSeps StringMaker

Type MultiSelectPaintable Extends SelectionHudPaintable
    Field rootNameList_MultiSelectPaintable:BasicArrayList
    Field totalCharArray_MultiSelectPaintable:Int[]
    Field rootNamesString_MultiSelectPaintable:String
    Field TOTAL_MultiSelectPaintable:String
    Field backgroundColor_MultiSelectPaintable:Int
    Field totalWidth_MultiSelectPaintable:Int
    Field textLine2Y_MultiSelectPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MultiSelectPaintable()
        Self.rootNameList_MultiSelectPaintable = New BasicArrayListD.jinit_BasicArrayListD()
        Self.totalCharArray_MultiSelectPaintable = NullUtil_S.getInstance().NULL_CHAR_ARRAY
        Self.rootNamesString_MultiSelectPaintable = StringUtil_S.getInstance().EMPTY_STRING
        Self.TOTAL_MultiSelectPaintable = "Total Selected: "
        Self.backgroundColor_MultiSelectPaintable = BasicColorFactory_S.getInstance().GREY.intValue()
    End Method
    

    Method jinit_MultiSelectPaintable:MultiSelectPaintable()
        Self.jinit_SelectionHudPaintable()
        Self.jfields_MultiSelectPaintable()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Super.updateMeasurement(graphics_l)
        Local font_l:Font = graphics_l.getFont()
        Self.totalWidth_MultiSelectPaintable = font_l.stringWidth(Self.TOTAL_MultiSelectPaintable)
        Self.textLine2Y_MultiSelectPaintable = (Self.y + font_l.getHeight())
    End Method
    

    Method update_a1(list:BasicArrayList)
        Self.clear()
        Local size:Int = list.size()
        Self.totalCharArray_MultiSelectPaintable = Int[](Self.getPrimitiveLongUtil().getCharArray(size))
        If 1 Then
            Local index:Int = list.size() - 1
            #jl1
            While index >= 0
            Local rtsLayer_l:RTSLayer = RTSLayer(list.get(index))
            If (Not Self.rootNameList_MultiSelectPaintable.contains(rtsLayer_l.getRootName())) Then
                Self.rootNameList_MultiSelectPaintable.add(rtsLayer_l.getRootName())
            End If
                index :- 1
            Wend
        End If
        Local COMMA_SEP:String = CommonSeps_S.getInstance().COMMA_SEP
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If 1 Then
            Local index:Int = Self.rootNameList_MultiSelectPaintable.size() - 1
            #jl2
            While index >= 0
            Local rootName:String = jcast_MultiSelectPaintable_string(Self.rootNameList_MultiSelectPaintable.get(index))
            stringBuffer.append(rootName)
            If index <> 0 Then
                stringBuffer.append(COMMA_SEP)
            End If
                index :- 1
            Wend
        End If
        Self.rootNamesString_MultiSelectPaintable = stringBuffer.toString()
    End Method
    

    Method clear()
        Self.rootNameList_MultiSelectPaintable.clear()
    End Method
    

    Method paint(graphics_l:Graphics)
        graphics_l.setColor(Self.backgroundColor_MultiSelectPaintable)
        Local jhaN78672:Int = Self.getX(); Local jhaN78694:Int = Self.getWidth(); graphics_l.drawRect(jhaN78672, Self.y, jhaN78694, Self.getHeight())
        graphics_l.setColor(Self.getColor())
        graphics_l.drawString(Self.TOTAL_MultiSelectPaintable, Self.textX, Self.y, 0)
        graphics_l.drawChars(Self.totalCharArray_MultiSelectPaintable, 0, Self.getPrimitiveLongUtil().getCurrentTotalDigits(), Self.textX + Self.totalWidth_MultiSelectPaintable, Self.y, 0)
        graphics_l.drawString(Self.rootNamesString_MultiSelectPaintable, Self.textX, Self.textLine2Y_MultiSelectPaintable, 0)
    End Method
End Type

Type MultiSelectPaintable_S
    Global jinst:MultiSelectPaintable_S

    Function jc:MultiSelectPaintable_S()
        If jinst = Null Then
            jinst = New MultiSelectPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_MultiSelectPaintable_string:String(o:Object)
    Return String(o)
End Function

