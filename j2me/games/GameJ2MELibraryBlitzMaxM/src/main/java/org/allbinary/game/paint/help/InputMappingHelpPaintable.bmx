' Generated Code Do Not Modify
' package org.allbinary.game.paint.help
' juses HelpPaintable LogUtil CommonStrings CommonSeps StringUtil BasicColorFactory GameKeyFactory GameKey GameInputMapping BasicArrayList BasicColorUtil BasicColor UpdateMyFontProperties Font StringMaker Input Graphics CommonLabels PlatformInputMappingFactory PersistentInputMapping

Type InputMappingHelpPaintable Extends HelpPaintable
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field commonSeps_t:CommonSeps
    Field stringUtil_t:StringUtil
    Field basicColorFactory_InputMappingHelpPaintable_t:BasicColorFactory
    Field NONE_InputMappingHelpPaintable:GameKey
    Field EMPTY_STRING_InputMappingHelpPaintable:String
    Field gameInputMappingArray_InputMappingHelpPaintable:GameInputMapping[]
    Field keyMappingArray_InputMappingHelpPaintable:BasicArrayList[]
    Field actionBasicColor_InputMappingHelpPaintable:BasicColor[]
    Field inputBasicColorArray_InputMappingHelpPaintable:BasicColor[][]
    Field selectedBasicColor_InputMappingHelpPaintable:BasicColor
    Field updateMyFontProperties_InputMappingHelpPaintable_t:UpdateMyFontProperties

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputMappingHelpPaintable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.commonSeps_t = CommonSeps_S.getInstance()
        Self.stringUtil_t = StringUtil_S.getInstance()
        Self.basicColorFactory_InputMappingHelpPaintable_t = BasicColorFactory_S.getInstance()
        Self.NONE_InputMappingHelpPaintable = GameKeyFactory_S.getInstance().NONE
        Self.EMPTY_STRING_InputMappingHelpPaintable = StringUtil_S.getInstance().EMPTY_STRING
        Self.keyMappingArray_InputMappingHelpPaintable = New BasicArrayList[0]
        Self.actionBasicColor_InputMappingHelpPaintable = BasicColorUtil_S.getInstance().ZERO_ARRAY
        Self.inputBasicColorArray_InputMappingHelpPaintable = InputMappingHelpPaintable_S.jnewArray2_BasicColor(0, 0)
        Self.updateMyFontProperties_InputMappingHelpPaintable_t = New UpdateMyFontProperties.jinit_UpdateMyFontProperties()
    End Method
    

    Method jinit_InputMappingHelpPaintable:InputMappingHelpPaintable(gameInputMappingArray:GameInputMapping[], backgroundBasicColor:BasicColor, basicColor_l:BasicColor)
        Self.jinit_HelpPaintable("Input Mapping", backgroundBasicColor, basicColor_l)
        Self.jfields_InputMappingHelpPaintable()
        Self.gameInputMappingArray_InputMappingHelpPaintable = gameInputMappingArray
        Self.update(Self.NONE_InputMappingHelpPaintable, Self.NONE_InputMappingHelpPaintable)
        If (backgroundBasicColor = Self.basicColorFactory_InputMappingHelpPaintable_t.WHITE) Or (basicColor_l = Self.basicColorFactory_InputMappingHelpPaintable_t.WHITE) Then
            Self.selectedBasicColor_InputMappingHelpPaintable = Self.basicColorFactory_InputMappingHelpPaintable_t.RED
        Else
            Self.selectedBasicColor_InputMappingHelpPaintable = Self.basicColorFactory_InputMappingHelpPaintable_t.WHITE
        End If
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Local updateMyFontProperties_l:UpdateMyFontProperties = New UpdateMyFontProperties.jinit_UpdateMyFontProperties()
        updateMyFontProperties_l.charHeight = font_l.getHeight()
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local inputInfo:String[] = Self.inputInfo
        Local size:Int = inputInfo.Length
        updateMyFontProperties_l.actionStringArray = New String[size]
        updateMyFontProperties_l.keymappingBeginWidthArray = New Int[size]
        updateMyFontProperties_l.actionStringDeltaXArray = New Int[size]
        updateMyFontProperties_l.inputDeltaXArray = JR.jnewArray2_Int(size, 0)
        updateMyFontProperties_l.sepArray = JR.jnewArray2_String(size, 0)
        updateMyFontProperties_l.sepWidthArray = JR.jnewArray2_Int(size, 0)
        Local list:BasicArrayList
        Local keyMappings:String = ""
        Local actionString:String = ""
        Local input_l:Input
        Local size2:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            list = Self.keyMappingArray_InputMappingHelpPaintable[index]
            keyMappings = Self.get(list)
            stringMaker_l.delete_(0, stringMaker_l.length())
            actionString = stringMaker_l.append(inputInfo[index]).append(Self.commonSeps_t.COLON).append(Self.commonSeps_t.SPACE).append(Self.commonSeps_t.SPACE).toString()
            updateMyFontProperties_l.actionStringArray[index] = actionString
            stringMaker_l.delete_(0, stringMaker_l.length())
            updateMyFontProperties_l.keymappingBeginWidthArray[index] = (font_l.stringWidth(stringMaker_l.append(updateMyFontProperties_l.actionStringArray[index]).append(keyMappings).toString()) Sar 1)
            updateMyFontProperties_l.actionStringDeltaXArray[index] = font_l.stringWidth(actionString)
            size2 = list.size()
            updateMyFontProperties_l.inputDeltaXArray[index] = New Int[size2]
            updateMyFontProperties_l.sepArray[index] = New String[size2]
            updateMyFontProperties_l.sepWidthArray[index] = New Int[size2]
            If 1 Then
                Local index2:Int = 0
                #jl2
                While index2 < size2
                input_l = Input(list.objectArray[index2])
                updateMyFontProperties_l.inputDeltaXArray[index][index2] = font_l.stringWidth(input_l.getName())
                updateMyFontProperties_l.sepArray[index][index2] = Self.EMPTY_STRING_InputMappingHelpPaintable
                If (index2 + 1) < list.size() Then
                    If list.size() = 2 Then
                        updateMyFontProperties_l.sepArray[index][index2] = InputMappingHelpPaintable_S.jc().AND_
                    Else
                        If (index2 + 2) = list.size() Then
                            updateMyFontProperties_l.sepArray[index][index2] = InputMappingHelpPaintable_S.jc().MORE_THAN_TWO_IN_LIST_AND
                        Else
                            updateMyFontProperties_l.sepArray[index][index2] = InputMappingHelpPaintable_S.jc().SEP
                        End If
                    End If
                End If
                If updateMyFontProperties_l.sepArray[index][index2] <> Self.EMPTY_STRING_InputMappingHelpPaintable Then
                    updateMyFontProperties_l.sepWidthArray[index][index2] = font_l.stringWidth(updateMyFontProperties_l.sepArray[index][index2])
                End If
                    index2 :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
        Self.updateMyFontProperties_InputMappingHelpPaintable_t = updateMyFontProperties_l
        Super.updateMeasurement(graphics_l)
    End Method
    

    Method update(selectedGameKey:GameKey, selectedInput:Input)
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Self.logUtil_t.putF(stringMaker_l.append(CommonLabels_S.getInstance().START_LABEL).append("selected GameKey: ").append(Self.stringUtil_t.toString(selectedGameKey)).append(" Input: ").append(Self.stringUtil_t.toString(selectedInput)).toString(), Self, Self.commonStrings_t.UPDATE)
        Local gameKeyMapping:PersistentInputMapping = PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance()
        Local size:Int = Self.gameInputMappingArray_InputMappingHelpPaintable.Length
        Local keyInfo:String[] = New String[size]
        Local keyMappingArray:BasicArrayList[] = New BasicArrayList[size]
        Local actionBasicColor:BasicColor[] = New BasicColor[size]
        Local inputBasicColorArray:BasicColor[][] = New BasicColor[][size]
        Local gameInputMapping_l:GameInputMapping
        Local gameKey_l:GameKey
        Local list:BasicArrayList
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            gameInputMapping_l = Self.gameInputMappingArray_InputMappingHelpPaintable[index]
            gameKey_l = gameInputMapping_l.getGameKey()
            list = BasicArrayList(gameKeyMapping.getInputMapping().getMappedInput(gameKey_l))
            Local size2:Int = list.size()
            inputBasicColorArray[index] = New BasicColor[size2]
            If 1 Then
                Local index2:Int = 0
                #jl4
                While index2 < size2
                inputBasicColorArray[index][index2] = Self.basicColor_t
                    index2 :+ 1
                Wend
            End If
            If gameKey_l = selectedGameKey Then
                stringMaker_l.delete_(0, stringMaker_l.length())
                Self.logUtil_t.putF(stringMaker_l.append("Found: selected GameKey: ").append(Self.stringUtil_t.toString(selectedGameKey)).toString(), Self, Self.commonStrings_t.UPDATE)
                actionBasicColor[index] = Self.selectedBasicColor_InputMappingHelpPaintable
                Local indexOfSelectedInput:Int = list.indexOf(selectedInput)
                If indexOfSelectedInput >= 0 Then
                    stringMaker_l.delete_(0, stringMaker_l.length())
                    Self.logUtil_t.putF(stringMaker_l.append("Found: selected Input: ").append(Self.stringUtil_t.toString(selectedInput)).toString(), Self, Self.commonStrings_t.UPDATE)
                    inputBasicColorArray[index][indexOfSelectedInput] = Self.selectedBasicColor_InputMappingHelpPaintable
                End If
            Else
                actionBasicColor[index] = Self.basicColor_t
            End If
            keyInfo[index] = gameInputMapping_l.getName()
            keyMappingArray[index] = list
                index :+ 1
            Wend
        End If
        Self.keyMappingArray_InputMappingHelpPaintable = keyMappingArray
        Self.actionBasicColor_InputMappingHelpPaintable = actionBasicColor
        Self.inputBasicColorArray_InputMappingHelpPaintable = inputBasicColorArray
        Super.setInputInfoP(keyInfo)
        Self.myFontProcessor_t = Self.updateMyFontProcessor
    End Method
    

    Method get:String(keyList:BasicArrayList)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local key:Input
        Local size:Int = keyList.size()
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            key = Input(keyList.objectArray[index])
            stringBuffer.append(key.getName())
            If (index + 1) < keyList.size() Then
                If keyList.size() = 2 Then
                    stringBuffer.append(InputMappingHelpPaintable_S.jc().AND_)
                Else
                    If (index + 2) = keyList.size() Then
                        stringBuffer.append(InputMappingHelpPaintable_S.jc().MORE_THAN_TWO_IN_LIST_AND)
                    Else
                        stringBuffer.append(InputMappingHelpPaintable_S.jc().SEP)
                    End If
                End If
            End If
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_t.process(graphics_l)
        Local halfWidth:Int = Self.displayInfo.getLastHalfWidth()
        graphics_l.setColor(Self.basicColor_t.intValue())
        graphics_l.drawString(Self.title, halfWidth - Self.titleBeginWidth, Self.updateMyFontProperties_InputMappingHelpPaintable_t.charHeight, Self.anchor)
        Local inputInfo:String[] = Self.inputInfo
        Local size:Int = inputInfo.Length
        Local y:Int = 0
        Local deltaX:Int = 0
        Local size2:Int = 0
        Local actionString:String = ""
        Local input_l:Input
        Local list:BasicArrayList
        Local sep:String = ""
        Local beginWidth:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl6
            While index < size
            y = (index + 3) * Self.updateMyFontProperties_InputMappingHelpPaintable_t.charHeight
            deltaX = 0
            list = Self.keyMappingArray_InputMappingHelpPaintable[index]
            size2 = list.size()
            beginWidth = Self.updateMyFontProperties_InputMappingHelpPaintable_t.keymappingBeginWidthArray[index]
            graphics_l.setColor(Self.actionBasicColor_InputMappingHelpPaintable[index].intValue())
            actionString = Self.updateMyFontProperties_InputMappingHelpPaintable_t.actionStringArray[index]
            graphics_l.drawString(actionString, (halfWidth - beginWidth) + deltaX, y, Self.anchor)
            deltaX :+ Self.updateMyFontProperties_InputMappingHelpPaintable_t.actionStringDeltaXArray[index]
            If 1 Then
                Local index2:Int = 0
                #jl7
                While index2 < size2
                input_l = Input(list.objectArray[index2])
                graphics_l.setColor(Self.inputBasicColorArray_InputMappingHelpPaintable[index][index2].intValue())
                graphics_l.drawString(input_l.getName(), (halfWidth - beginWidth) + deltaX, y, Self.anchor)
                deltaX :+ Self.updateMyFontProperties_InputMappingHelpPaintable_t.inputDeltaXArray[index][index2]
                sep = Self.updateMyFontProperties_InputMappingHelpPaintable_t.sepArray[index][index2]
                graphics_l.setColor(Self.basicColor_t.intValue())
                graphics_l.drawString(sep, (halfWidth - beginWidth) + deltaX, y, Self.anchor)
                deltaX :+ Self.updateMyFontProperties_InputMappingHelpPaintable_t.sepWidthArray[index][index2]
                    index2 :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
    End Method
End Type

Type InputMappingHelpPaintable_S
    Global jinst:InputMappingHelpPaintable_S
    Field AND_:String
    Field SEP:String
    Field MORE_THAN_TWO_IN_LIST_AND:String

    Function jc:InputMappingHelpPaintable_S()
        If jinst = Null Then
            jinst = New InputMappingHelpPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.AND_ = " and "
        Self.SEP = ", "
        Self.MORE_THAN_TWO_IN_LIST_AND = ", and "
    End Method

    Function jnewArray2_BasicColor:BasicColor[][](a:Int, b:Int)
        Local result:BasicColor[][] = New BasicColor[][a]
        For Local i:Int = 0 Until a
            result[i] = New BasicColor[b]
        Next
        Return result
    End Function

    Function jnewArray2_String:String[][](a:Int, b:Int)
        Local result:String[][] = New String[][a]
        For Local i:Int = 0 Until a
            result[i] = New String[b]
        Next
        Return result
    End Function
End Type

