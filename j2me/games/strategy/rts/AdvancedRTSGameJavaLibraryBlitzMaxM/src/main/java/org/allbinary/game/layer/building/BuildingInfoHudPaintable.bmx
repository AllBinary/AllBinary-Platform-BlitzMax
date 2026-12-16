' Generated Code Do Not Modify
' package org.allbinary.game.layer.building
' juses SelectionHudPaintable LogUtil NumberStringHud NullPathFindingLayer PathFindingLayerInterface NumberStringHudFactory BasicHudFactory BasicColor CommonStrings Exception Font Graphics MathUtil MyFontProcessor BuildingLayer

Type BuildingInfoHudPaintable Extends SelectionHudPaintable
    Field logUtil_t:LogUtil
    Field HEALTH_BuildingInfoHudPaintable:String
    Field productivityHud_BuildingInfoHudPaintable:NumberStringHud
    Field efficiencyHud_BuildingInfoHudPaintable:NumberStringHud
    Field healthHud_BuildingInfoHudPaintable:NumberStringHud
    Field maxHealthHud_BuildingInfoHudPaintable:NumberStringHud
    Field rtsLayer_BuildingInfoHudPaintable:PathFindingLayerInterface
    Field currentHealth_BuildingInfoHudPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BuildingInfoHudPaintable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.HEALTH_BuildingInfoHudPaintable = "Health:"
        Self.rtsLayer_BuildingInfoHudPaintable = NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER
        Self.currentHealth_BuildingInfoHudPaintable = 0
    End Method
    

    Method jinit_BuildingInfoHudPaintable:BuildingInfoHudPaintable()
        Self.jinit_SelectionHudPaintable()
        Self.jfields_BuildingInfoHudPaintable()
        Local numberStringHudFactory_l:NumberStringHudFactory = NumberStringHudFactory(NumberStringHudFactory_S.getInstance())
        Local productivityHud:NumberStringHud = numberStringHudFactory_l.NULL_NUMBER_STRING_HUD
        Local efficiencyHud:NumberStringHud = numberStringHudFactory_l.NULL_NUMBER_STRING_HUD
        Local healthHud:NumberStringHud = numberStringHudFactory_l.NULL_NUMBER_STRING_HUD
        Local maxHealthHud:NumberStringHud = numberStringHudFactory_l.NULL_NUMBER_STRING_HUD
        Try
            Local basicHudFactory_l:BasicHudFactory = BasicHudFactory(BasicHudFactory_S.getInstance())
            Local basicColor_l:BasicColor = Self.getBasicColorP()
            Local textX:Int = Self.textX
            Local y:Int = Self.y
            productivityHud = New BuildingInfoHudPaintable_BuildingNumberHud.jinit_BuildingInfoHudPaintable_BuildingNumberHud("Productivity:", 999, basicHudFactory_l, basicColor_l, textX, y, 1, 0, True)
            efficiencyHud = New BuildingInfoHudPaintable_BuildingNumberHud.jinit_BuildingInfoHudPaintable_BuildingNumberHud("Efficiency:", 999, basicHudFactory_l, basicColor_l, textX, y, 2, 0, False)
            healthHud = New BuildingInfoHudPaintable_BuildingNumberHud.jinit_BuildingInfoHudPaintable_BuildingNumberHud(Self.HEALTH_BuildingInfoHudPaintable, 99999, basicHudFactory_l, basicColor_l, textX, y, 3, 0, True)
            maxHealthHud = New BuildingInfoHudPaintable_BuildingNumberHud.jinit_BuildingInfoHudPaintable_BuildingNumberHud("/ ", 99999, basicHudFactory_l, basicColor_l, textX, y, 3, (Self.HEALTH_BuildingInfoHudPaintable).Length + 1, False)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t, e)
        End Try
        Self.productivityHud_BuildingInfoHudPaintable = productivityHud
        Self.efficiencyHud_BuildingInfoHudPaintable = efficiencyHud
        Self.healthHud_BuildingInfoHudPaintable = healthHud
        Self.maxHealthHud_BuildingInfoHudPaintable = maxHealthHud
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Local totalLength:Int = (Self.HEALTH_BuildingInfoHudPaintable).Length + MathUtil_S.getInstance().getTotalDigits(Self.currentHealth_BuildingInfoHudPaintable)
        Self.maxHealthHud_BuildingInfoHudPaintable.setX(Self.textX + MyFontProcessor_S.defaultStringWidth(font_l, totalLength))
        Self.myFontProcessor_t = MyFontProcessor(MyFontProcessor_S.getInstance())
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Super.setBasicColorP(basicColor_l)
        Self.productivityHud_BuildingInfoHudPaintable.setBasicColorP(basicColor_l)
        Self.efficiencyHud_BuildingInfoHudPaintable.setBasicColorP(basicColor_l)
        Self.healthHud_BuildingInfoHudPaintable.setBasicColorP(basicColor_l)
        Self.maxHealthHud_BuildingInfoHudPaintable.setBasicColorP(basicColor_l)
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paint(graphics_l)
        Self.myFontProcessor_t.process(graphics_l)
        Self.productivityHud_BuildingInfoHudPaintable.paint(graphics_l)
        Self.efficiencyHud_BuildingInfoHudPaintable.paint(graphics_l)
        Self.healthHud_BuildingInfoHudPaintable.paint(graphics_l)
        Self.maxHealthHud_BuildingInfoHudPaintable.paint(graphics_l)
        Self.getAnimationInterface().paintXY(graphics_l, Self.imageX, Self.y)
    End Method
    

    Method updateSelectionInfo()
        Local buildingLayer_l:BuildingLayer = BuildingLayer(Self.rtsLayer_BuildingInfoHudPaintable)
        Self.setName(buildingLayer_l.getName())
        Self.setAnimationInterface(buildingLayer_l.getVerticleBuildAnimationInterface())
        Self.productivityHud_BuildingInfoHudPaintable.set(buildingLayer_l.getProductivity())
        Self.efficiencyHud_BuildingInfoHudPaintable.set(buildingLayer_l.getEfficiency() / 100)
        Self.currentHealth_BuildingInfoHudPaintable = buildingLayer_l.getHealthInterface().getHealth()
        Self.healthHud_BuildingInfoHudPaintable.set(Self.currentHealth_BuildingInfoHudPaintable)
        Self.myFontProcessor_t = Self.updateMyFontProcessor
        Self.maxHealthHud_BuildingInfoHudPaintable.set(buildingLayer_l.getHealthInterface().getMaxHealth())
    End Method
    

    Method setRtsLayer(rtsLayer:PathFindingLayerInterface)
        Self.rtsLayer_BuildingInfoHudPaintable = rtsLayer
    End Method
End Type

Type BuildingInfoHudPaintable_S
    Global jinst:BuildingInfoHudPaintable_S
    Field instance:BuildingInfoHudPaintable

    Function jc:BuildingInfoHudPaintable_S()
        If jinst = Null Then
            jinst = New BuildingInfoHudPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BuildingInfoHudPaintable.jinit_BuildingInfoHudPaintable()
    End Method
    

    Function getInstance:BuildingInfoHudPaintable()
        Return BuildingInfoHudPaintable_S.jc().instance
    End Function
End Type

Type BuildingInfoHudPaintable_BuildingNumberHud Extends NumberStringHud
    Field baseTextX_BuildingNumberHud:Int
    Field baseY_BuildingNumberHud:Int
    Field row_BuildingNumberHud:Int
    Field prefixLength_BuildingNumberHud:Int
    Field positionBeforeMeasurement_BuildingNumberHud:Int
        

        Method jinit_BuildingInfoHudPaintable_BuildingNumberHud:BuildingInfoHudPaintable_BuildingNumberHud(label:String, maximum:Int, basicHudFactory_l:BasicHudFactory, basicColor_l:BasicColor, baseTextX:Int, baseY:Int, row:Int, prefixLength:Int, positionBeforeMeasurement:Int)
            Self.jinit_NumberStringHud(label, maximum, basicHudFactory_l.ABSOLUTE, basicHudFactory_l.HORIZONTAL, 0, basicColor_l)
            Self.baseTextX_BuildingNumberHud = baseTextX
            Self.baseY_BuildingNumberHud = baseY
            Self.row_BuildingNumberHud = row
            Self.prefixLength_BuildingNumberHud = prefixLength
            Self.positionBeforeMeasurement_BuildingNumberHud = positionBeforeMeasurement
            Return Self
        End Method
        

        Method updateMeasurement(graphics_l:Graphics)
            If (Not Self.positionBeforeMeasurement_BuildingNumberHud) Then
                Super.updateMeasurement(graphics_l)
            End If
            Local font_l:Font = graphics_l.getFont()
            Self.updateMaxWidth = Self.baseTextX_BuildingNumberHud + (Self.prefixLength_BuildingNumberHud * font_l.getHeight())
            Self.updateMaxHeight = Self.baseY_BuildingNumberHud + (Self.row_BuildingNumberHud * font_l.getHeight())
            If Self.positionBeforeMeasurement_BuildingNumberHud Then
                Super.updateMeasurement(graphics_l)
            End If
        End Method
End Type

Type BuildingInfoHudPaintable_BuildingNumberHud_S
    Global jinst:BuildingInfoHudPaintable_BuildingNumberHud_S

    Function jc:BuildingInfoHudPaintable_BuildingNumberHud_S()
        If jinst = Null Then
            jinst = New BuildingInfoHudPaintable_BuildingNumberHud_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

