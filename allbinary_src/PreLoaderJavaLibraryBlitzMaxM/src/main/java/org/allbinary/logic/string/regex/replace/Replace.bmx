' Generated Code Do Not Modify
' package org.allbinary.logic.string.regex.replace
' juses LogUtil J2SEUtil HashMap StdUtil JInteger StringMaker JSystem LogConfigTypes LogConfigTypeFactory StringUtil AppUrlGlobals URLGLOBALS Exception

Type Replace Extends JObject
    Field logUtil_Replace_t:LogUtil
    Field j2seUtil_Replace_t:J2SEUtil
    Field REPLACERS__Replace:String
    Field ALL_Replace_f:String
    Field FOUND_KEY_Replace:String
    Field hashMap_Replace_t:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Replace()
        Self.logUtil_Replace_t = LogUtil_S.getInstance()
        Self.j2seUtil_Replace_t = J2SEUtil_S.getInstance()
        Self.REPLACERS__Replace = "Replacers: "
        Self.ALL_Replace_f = "all"
        Self.FOUND_KEY_Replace = "found key total: "
    End Method
    

    Method jinit_Replace:Replace(key:String, value:String)
        Self.jfields_Replace()
        Self.hashMap_Replace_t = StdUtil_S.getInstance().createHashMap()
        Self.hashMap_Replace_t.put([String(key)], [String(value)])
        Return Self
    End Method
    

    Method jinit_Replace:Replace(keys:String[], values:String[])
        Self.jfields_Replace()
        Self.hashMap_Replace_t = StdUtil_S.getInstance().createHashMap()
        Self.hashMap_Replace_t.put(keys, values)
        Return Self
    End Method
    

    Method jinit_Replace:Replace(hashMap_l:HashMap)
        Self.jfields_Replace()
        Self.hashMap_Replace_t = hashMap_l
        Return Self
    End Method
    

    Method all:String(replace_l:String)
        Return Self.upTo(replace_l, JInteger_S.jc().MIN_VALUE)
    End Method
    

    Method upTo:String(replace_l:String, total:Int)
        Local newStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local totalNumberOfReplaces:Int = 0
        Local keys:String[]
        Local values:String[]
        Local keyArray:Object[] = Self.j2seUtil_Replace_t.getHashMapAsArray(Self.hashMap_Replace_t)
        Local size:Int = keyArray.Length
        If 1 Then
            Local index2:Int = 0
            #jl1
            While index2 < size
            keys = String[](keyArray[index2])
            values = String[](Self.hashMap_Replace_t.get(keys))
            Local foundTotal:Long = 0:Long
            Local index:Int = 0
            Local nextKey:String = ""
            Local end_:Int = 0
            Local nextSecondKey:String = ""
            Local begin2:Int = 0
            #jl2
            While index < (replace_l).Length
                Local begin:Int = JR.indexOf(replace_l, keys[0], index)
                If begin <> -1 Then
                    foundTotal :+ 1
                    If (foundTotal Mod 100:Long) = 0:Long Then
                        JR.out_println(Self.FOUND_KEY_Replace + String(foundTotal))
                    End If
                    nextKey = keys[0]
                    end_ = begin + (nextKey).Length
                    newStringBuffer.delete_(0, newStringBuffer.length())
                    newStringBuffer.append((replace_l)[0..begin])
                    newStringBuffer.append(values[0])
                    index = newStringBuffer.length()
                    newStringBuffer.append((replace_l)[end_..(replace_l).Length])
                    replace_l = newStringBuffer.toString()
                    If keys.Length > 1 Then
                        nextSecondKey = keys[1]
                        begin2 = JR.indexOf(replace_l, nextSecondKey, index)
                        If begin2 <> -1 Then
                            Local end2:Int = begin2 + (nextSecondKey).Length
                            newStringBuffer.delete_(0, newStringBuffer.length())
                            newStringBuffer.append((replace_l)[0..begin2])
                            newStringBuffer.append(values[1])
                            index = newStringBuffer.length()
                            newStringBuffer.append((replace_l)[end2..(replace_l).Length])
                            replace_l = newStringBuffer.toString()
                        End If
                    End If
                    totalNumberOfReplaces :+ 1
                    If (total <> JInteger_S.jc().MIN_VALUE) And (totalNumberOfReplaces >= total) Then
                        Exit jl2
                    End If
                Else
                    Exit jl2
                End If
            Wend
                index2 :+ 1
            Wend
        End If
        If totalNumberOfReplaces > 0 Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().REPLACE) Then
                Self.logUtil_Replace_t.putF("Total Number Of Replaces: " + String(totalNumberOfReplaces), Self, Self.ALL_Replace_f)
            End If
        End If
        Return replace_l
    End Method
    

    Method line:String(replace_l:String)
        Local newStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local totalNumberOfReplaces:Int = 0
        Local key:String = ""
        Local value:String = ""
        Local keyArray:Object[] = Self.j2seUtil_Replace_t.getHashMapAsArray(Self.hashMap_Replace_t)
        Local size:Int = keyArray.Length
        If 1 Then
            Local index2:Int = 0
            #jl3
            While index2 < size
            key = String(keyArray[index2])
            value = String(Self.hashMap_Replace_t.get(key))
            Local index:Int = 0
            #jl4
            While index < (replace_l).Length
                newStringBuffer.delete_(0, newStringBuffer.length())
                Local begin:Int = JR.indexOf(replace_l, key, index)
                If begin <> -1 Then
                    JR.out_println(Self.FOUND_KEY_Replace)
                    Local end_:Int = JR.indexOf(replace_l, Chr(10), begin + (key).Length) + 1
                    If end_ >= 0 Then
                        newStringBuffer.append((replace_l)[0..begin])
                        index = newStringBuffer.length()
                        newStringBuffer.append((replace_l)[end_..(replace_l).Length])
                        replace_l = newStringBuffer.toString()
                        totalNumberOfReplaces :+ 1
                    End If
                Else
                    Exit jl4
                End If
            Wend
                index2 :+ 1
            Wend
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().REPLACE) Then
            Self.logUtil_Replace_t.putF("Total Number Of Replaces: " + String(totalNumberOfReplaces), Self, Self.ALL_Replace_f)
        End If
        Return replace_l
    End Method
End Type

Type Replace_S
    Global jinst:Replace_S

    Function jc:Replace_S()
        If jinst = Null Then
            jinst = New Replace_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function main(args:String[])
        Try
            Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
            Local appUrlGlobals_l:AppUrlGlobals = New AppUrlGlobals.jinit_AppUrlGlobals()
            appUrlGlobals_l.setWebappPath("G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools")
            URLGLOBALS_S.init(appUrlGlobals_l)
            Local testString:String = "~qsuper gun~q big tank ~qgoodgunriflegun"
            Local replace_l:Replace = New Replace.jinit_Replace("gun", "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz")
            JR.out_println("Old String: " + testString)
            testString = replace_l.all(testString)
            JR.out_println("New String: " + testString)
            Local replaceCat:Replace = New Replace.jinit_Replace("abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz", stringUtil_l.EMPTY_STRING)
            testString = replaceCat.all(testString)
            JR.out_println("New String: " + testString)
        Catch e:Exception
        End Try
    End Function
End Type

