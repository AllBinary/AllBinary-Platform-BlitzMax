' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses BasicColor BasicColorFactory StringUtil

Type SmallBasicColorCacheFactory Extends JObject
    Field SIZE_SmallBasicColorCacheFactory:Int
    Field INDEX_TO_COLOR_SmallBasicColorCacheFactory:Int[]
    Field BASIC_COLOR_ARRAY_SmallBasicColorCacheFactory:BasicColor[]
    Field colorIndex_SmallBasicColorCacheFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SmallBasicColorCacheFactory()
        Self.SIZE_SmallBasicColorCacheFactory = 255
        Self.INDEX_TO_COLOR_SmallBasicColorCacheFactory = New Int[Self.SIZE_SmallBasicColorCacheFactory]
        Self.BASIC_COLOR_ARRAY_SmallBasicColorCacheFactory = New BasicColor[Self.SIZE_SmallBasicColorCacheFactory]
        Self.colorIndex_SmallBasicColorCacheFactory = 0
    End Method
    

    Method jinit_SmallBasicColorCacheFactory:SmallBasicColorCacheFactory()
        Self.jfields_SmallBasicColorCacheFactory()
        Return Self
    End Method
    

    Method add(basicDefaultColor:BasicColor)
        Self.BASIC_COLOR_ARRAY_SmallBasicColorCacheFactory[Self.colorIndex_SmallBasicColorCacheFactory] = basicDefaultColor
        Self.INDEX_TO_COLOR_SmallBasicColorCacheFactory[Self.colorIndex_SmallBasicColorCacheFactory] = basicDefaultColor.intValue()
        Self.colorIndex_SmallBasicColorCacheFactory :+ 1
    End Method
    

    Method getAndOrCreate:BasicColor(colorAsInt:Int)
        Local basicColor_l:BasicColor
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.SIZE_SmallBasicColorCacheFactory
            If Self.INDEX_TO_COLOR_SmallBasicColorCacheFactory[index] = colorAsInt Then
                Return Self.BASIC_COLOR_ARRAY_SmallBasicColorCacheFactory[index]
            End If
                index :+ 1
            Wend
        End If
        Local ALPHA_MASK:Int = $FF000000
        basicColor_l = BasicColorFactory_S.getInstance().createInstanceAN(colorAsInt & ALPHA_MASK, colorAsInt & $00FFFFFF, StringUtil_S.getInstance().EMPTY_STRING)
        Self.add(basicColor_l)
        Return basicColor_l
    End Method
End Type

Type SmallBasicColorCacheFactory_S
    Global jinst:SmallBasicColorCacheFactory_S
    Field instance:SmallBasicColorCacheFactory

    Function jc:SmallBasicColorCacheFactory_S()
        If jinst = Null Then
            jinst = New SmallBasicColorCacheFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SmallBasicColorCacheFactory.jinit_SmallBasicColorCacheFactory()
    End Method
    

    Function getInstance:SmallBasicColorCacheFactory()
        Return SmallBasicColorCacheFactory_S.jc().instance
    End Function
End Type

