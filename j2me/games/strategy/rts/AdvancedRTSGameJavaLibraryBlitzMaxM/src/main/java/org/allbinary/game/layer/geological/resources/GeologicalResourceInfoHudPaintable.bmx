' Generated Code Do Not Modify
' package org.allbinary.game.layer.geological.resources
' juses WaypointInfoHudPaintable KeyValueDrawCharArray Font Graphics RTSLayer BasicArrayList GeologicalGeographicMapCellPosition

Type GeologicalResourceInfoHudPaintable Extends WaypointInfoHudPaintable
    Field keyvalueDrawString_GeologicalResourceInfoHudPaintable:KeyValueDrawCharArray
    Field fontHeight_GeologicalResourceInfoHudPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeologicalResourceInfoHudPaintable()
        Self.fontHeight_GeologicalResourceInfoHudPaintable = 0
    End Method
    

    Method jinit_GeologicalResourceInfoHudPaintable:GeologicalResourceInfoHudPaintable()
        Self.jinit_WaypointInfoHudPaintable()
        Self.jfields_GeologicalResourceInfoHudPaintable()
        Self.keyvalueDrawString_GeologicalResourceInfoHudPaintable = New KeyValueDrawCharArray.jinit_KeyValueDrawCharArray(GeologicalResourceInfoHudPaintable_S.jc().RESOURCES, Self.textX)
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Super.updateMeasurement(graphics_l)
        Local font_l:Font = graphics_l.getFont()
        Self.fontHeight_GeologicalResourceInfoHudPaintable = (2 * font_l.getHeight())
    End Method
    

    Method updateSelectionInfo()
        Super.updateSelectionInfo()
        Local rtsLayer_l:RTSLayer = RTSLayer(Self.rtsLayerP)
        Local list:BasicArrayList = BasicArrayList(rtsLayer_l.geographicMapCellPositionAreaBase_t.getOccupyingGeographicMapCellPositionList())
        Local total:Int = 0
        If 1 Then
            Local index:Int = list.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Local geographicMapCellPosition:GeologicalGeographicMapCellPosition = GeologicalGeographicMapCellPosition(list.get(index))
            total :+ geographicMapCellPosition.getGeologicalResource().getTotal()
            Wend
        End If
        Self.keyvalueDrawString_GeologicalResourceInfoHudPaintable.update(Self.getPrimitiveLongUtil().getCharArray(total), Self.getPrimitiveLongUtil().getCurrentTotalDigits())
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paint(graphics_l)
        Self.keyvalueDrawString_GeologicalResourceInfoHudPaintable.paint(graphics_l, (Self.y + Self.fontHeight_GeologicalResourceInfoHudPaintable))
    End Method
End Type

Type GeologicalResourceInfoHudPaintable_S
    Global jinst:GeologicalResourceInfoHudPaintable_S
    Field RESOURCES:String

    Function jc:GeologicalResourceInfoHudPaintable_S()
        If jinst = Null Then
            jinst = New GeologicalResourceInfoHudPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.RESOURCES = "Resources: "
    End Method
End Type

