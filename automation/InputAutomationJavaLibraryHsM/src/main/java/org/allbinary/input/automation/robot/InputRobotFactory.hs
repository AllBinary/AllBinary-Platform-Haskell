{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.robot
module InputRobotFactory where

import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified Any -- same package or java.lang
import qualified InputRobotInterface -- same package or java.lang
import qualified InputRobot -- same package or java.lang
import qualified GraphicsDevice -- java.awt.GraphicsDevice
import qualified GraphicsEnvironment -- java.awt.GraphicsEnvironment
import qualified Collection -- java.util.Collection
import qualified Iterator -- java.util.Iterator
import qualified Set -- java.util.Set
import qualified HelpSet -- javax.help.HelpSet
import qualified HelpSetEvent -- javax.help.event.HelpSetEvent
import qualified HelpSetListener -- javax.help.event.HelpSetListener
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified JavaHelpSetNotifier -- org.allbinary.logic.java.help.JavaHelpSetNotifier
import qualified InterfaceUtil -- org.allbinary.logic.java.anyType.InterfaceUtil
import qualified SecuredNativeLibraryInterface -- org.allbinary.logic.system.loader.SecuredNativeLibraryInterface
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified ABHashtable -- org.allbinary.util.ABHashtable

default (Int, Int64, Double)

data InputRobotFactory = InputRobotFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , hashtable :: IORef (ABHashtable.ABHashtable)
    , helpSetListenerInterface :: IORef (HelpSetListener.HelpSetListener)
    }

instance JavaNull InputRobotFactory where
    javaNull = javaNullRecord "InputRobotFactory"

instance JavaEquals InputRobotFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq InputRobotFactory where
    (==) = jrecordEquals

instance JavaObjectClass InputRobotFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.automation.robot.InputRobotFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" InputRobotFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" InputRobotFactory a where
    jfieldOf object = object.commonStrings

instance (a ~ (ABHashtable.ABHashtable)) => JavaFieldOf.JFieldOf "hashtable" InputRobotFactory a where
    jfieldOf object = object.hashtable

instance (a ~ (HelpSetListener.HelpSetListener)) => JavaFieldOf.JFieldOf "helpSetListenerInterface" InputRobotFactory a where
    jfieldOf object = object.helpSetListenerInterface

inputRobotFactory :: InputRobotFactory
{-# NOINLINE inputRobotFactory #-}
inputRobotFactory = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO InputRobotFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    hashtable <- newIORef javaNull
    helpSetListenerInterface <- newIORef javaNull
    let this = InputRobotFactory header_ logUtil commonStrings hashtable helpSetListenerInterface
    jregisterLevel header_ this
    jregisterMethod header_ "addListener" (\() -> addListener_impl this)
    jregisterMethod header_ "add" (\() -> add_impl this)
    jregisterMethod header_ "loadLibraries" (\() -> loadLibraries_j0_impl this)
    jregisterMethod header_ "unloadLibraries" (\() -> unloadLibraries_impl this)
    jregisterMethod header_ "get" (\() -> get_j0_impl this)
    jregisterMethod header_ "get_1" (\() -> get_j1_impl this)
    pure this

initFields_ :: InputRobotFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.hashtable =<< (StdUtil.createHashtable ((jio (StdUtil.getInstance))))
    pure ()


-- throws Exception
getInstance :: IO (InputRobotFactory)
getInstance = do
        jpure (InputRobotFactory.inputRobotFactory)

new_ :: IO InputRobotFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: InputRobotFactory -> IO ()
init_ this = do
        initFields_ this
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
            ) $ do
            graphenv <- (GraphicsEnvironment.getLocalGraphicsEnvironment)
            screens <- (GraphicsEnvironment.getScreenDevices graphenv)
            inputRobotInterface <- newIORef =<< jpure (javaNull)
            forM_ [0 .. (jlength screens) - 1] $ \i -> javaIteration (pure ()) $ do
                jset inputRobotInterface ((javaCast (jio (InputRobot.new_1 (jindex screens (i)))) :: InputRobotInterface.InputRobotInterface))
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Adding Robot: " ++ (jio (InputRobotInterface.getName ((jget inputRobotInterface))))) this "getRobots")
                Control.Monad.void (ABHashtable.put ((jio (InputRobotFactory.get_j0 this))) (jio (InputRobotInterface.getName ((jget inputRobotInterface)))) (jget inputRobotInterface))
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Number Of Robots: " ++ javaToString (jio (ABHashtable.size ((jget (this).hashtable))))) this "getRobots")
        pure ()


addListener :: (JavaObjectClass this_) => this_ -> HelpSetListener.HelpSetListener -> IO (())
addListener object_ a1 = jmethod object_ "addListener" (\() -> (addListener_impl (javaCast object_ :: InputRobotFactory))) () a1

addListener_super :: (JavaObjectClass this_) => this_ -> HelpSetListener.HelpSetListener -> IO (())
addListener_super object_ a1 = (addListener_impl (javaCast object_ :: InputRobotFactory)) a1

addListener_impl :: InputRobotFactory -> HelpSetListener.HelpSetListener -> IO (())
addListener_impl this helpSetListenerInterface = do
        jset (this).helpSetListenerInterface (helpSetListenerInterface)
        pure ()


-- throws Exception
add :: (JavaObjectClass this_) => this_ -> InputRobotInterface.InputRobotInterface -> IO (())
add object_ a1 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: InputRobotFactory))) () a1

add_super :: (JavaObjectClass this_) => this_ -> InputRobotInterface.InputRobotInterface -> IO (())
add_super object_ a1 = (add_impl (javaCast object_ :: InputRobotFactory)) a1

add_impl :: InputRobotFactory -> InputRobotInterface.InputRobotInterface -> IO (())
add_impl this inputRobotInterface = do
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Adding InputRobotInterface: " ++ (jio (InputRobotInterface.getName inputRobotInterface))) this "add")
        Control.Monad.void (ABHashtable.put ((jio (InputRobotFactory.get_j0 this))) (jio (InputRobotInterface.getName inputRobotInterface)) inputRobotInterface)
        helpSet <- (InputRobotInterface.getHelpSet inputRobotInterface)
        if ((jget (this).helpSetListenerInterface) /= javaNull) then do
            if (helpSet /= javaNull) then do
                when (Prelude.not (jio (JavaHelpSetNotifier.isNotified helpSet))) $ do
                    helpSetEvent <- (HelpSetEvent.new_3 this helpSet (HelpSetEvent.hELPSET_ADDED))
                    Control.Monad.void (HelpSetListener.helpSetAdded ((jget (this).helpSetListenerInterface)) helpSetEvent)
            else do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Null HelpSet For: " ++ (jio (InputRobotInterface.getName inputRobotInterface))) this "add")
        else do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "No HelpSet Listener" this "add")
        pure ()


-- throws Exception
loadLibraries_j0 :: (JavaObjectClass this_) => this_ -> IO (())
loadLibraries_j0 object_ = jmethod object_ "loadLibraries" (\() -> (loadLibraries_j0_impl (javaCast object_ :: InputRobotFactory))) ()

loadLibraries_j0_super :: (JavaObjectClass this_) => this_ -> IO (())
loadLibraries_j0_super object_ = (loadLibraries_j0_impl (javaCast object_ :: InputRobotFactory))

loadLibraries_j0_impl :: InputRobotFactory -> IO (())
loadLibraries_j0_impl this = do
        set <- (ABHashtable.keySet ((jio (InputRobotFactory.get_j0 this))))
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Loading Libraries" this "loadLibraries")
        nameArray <- (Set.toArray set)
        size <- jpure ((jlength nameArray))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            inputRobotInterface <- (fmap (\value_ -> javaCast value_ :: InputRobotInterface.InputRobotInterface) (InputRobotFactory.get_j1 ((jio (InputRobotFactory.getInstance))) (javaCast (jindex nameArray (index)) :: String)))
            Control.Monad.void (InputRobotFactory.loadLibrary inputRobotInterface)
        pure ()


-- throws Exception
loadLibraries_j1 :: Collection.Collection -> IO (())
loadLibraries_j1 collection = do
        logUtil <- (LogUtil.getInstance)
        Control.Monad.void (LogUtil.putF logUtil "Loading Libraries" "InputRobotFactory" "loadLibraries")
        iterator <- (Collection.iterator collection)
        fix $ \loop -> pure () >>= \() -> when (jio (Iterator.hasNext iterator)) $ javaIteration (loop) $ do
            Control.Monad.void (InputRobotFactory.loadLibrary (javaCast (jio (Iterator.next iterator)) :: InputRobotInterface.InputRobotInterface))
        pure ()

-- The Java overloads of loadLibraries by their parameter count
class JArity_InputRobotFactory_loadLibraries f_ where
    loadLibraries :: f_


-- throws Exception
loadLibrary :: InputRobotInterface.InputRobotInterface -> IO (())
loadLibrary inputRobotInterface = do
        logUtil <- (LogUtil.getInstance)
        when (jio (InterfaceUtil.isImplemented (JavaClass "SecuredNativeLibraryInterface") inputRobotInterface)) $ do
            Control.Monad.void (LogUtil.putF logUtil ("Loading Library: " ++ (jio (InputRobotInterface.getName inputRobotInterface))) "InputRobotFactory" "loadLibraries")
            securedNativeLibraryInterface <- jpure ((javaCast inputRobotInterface :: SecuredNativeLibraryInterface.SecuredNativeLibraryInterface))
            Control.Monad.void (SecuredNativeLibraryInterface.load securedNativeLibraryInterface)
        pure ()


-- throws Exception
unloadLibraries :: (JavaObjectClass this_) => this_ -> IO (())
unloadLibraries object_ = jmethod object_ "unloadLibraries" (\() -> (unloadLibraries_impl (javaCast object_ :: InputRobotFactory))) ()

unloadLibraries_super :: (JavaObjectClass this_) => this_ -> IO (())
unloadLibraries_super object_ = (unloadLibraries_impl (javaCast object_ :: InputRobotFactory))

unloadLibraries_impl :: InputRobotFactory -> IO (())
unloadLibraries_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Unloading Libraries" this "unloadLibraries")
        set <- (ABHashtable.keySet ((jio (InputRobotFactory.get_j0 this))))
        inputRobotInterface <- newIORef =<< jpure (javaNull)
        inputRobotArray <- (Set.toArray set)
        size <- jpure ((jlength inputRobotArray))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (fmap (\value_ -> javaCast value_ :: InputRobotInterface.InputRobotInterface) (InputRobotFactory.get_j1 this (javaCast (jindex inputRobotArray (index)) :: String)))
            jset inputRobotInterface (assignedValue)
            when (jio (InterfaceUtil.isImplemented (JavaClass "SecuredNativeLibraryInterface") (jget inputRobotInterface))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Unloading Library: " ++ (jio (InputRobotInterface.getName ((jget inputRobotInterface))))) this "unloadLibraries")
                securedNativeLibraryInterface <- jpure ((javaCast (jget inputRobotInterface) :: SecuredNativeLibraryInterface.SecuredNativeLibraryInterface))
                Control.Monad.void (SecuredNativeLibraryInterface.unload securedNativeLibraryInterface)
        pure ()


-- throws Exception
get_j0 :: (JavaObjectClass this_) => this_ -> IO (ABHashtable.ABHashtable)
get_j0 object_ = jmethod object_ "get" (\() -> (get_j0_impl (javaCast object_ :: InputRobotFactory))) ()

get_j0_super :: (JavaObjectClass this_) => this_ -> IO (ABHashtable.ABHashtable)
get_j0_super object_ = (get_j0_impl (javaCast object_ :: InputRobotFactory))

get_j0_impl :: InputRobotFactory -> IO (ABHashtable.ABHashtable)
get_j0_impl this = do
        jpure ((jget (this).hashtable))


get_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (InputRobotInterface.InputRobotInterface)
get_j1 object_ a1 = jmethod object_ "get_1" (\() -> (get_j1_impl (javaCast object_ :: InputRobotFactory))) () a1

get_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (InputRobotInterface.InputRobotInterface)
get_j1_super object_ a1 = (get_j1_impl (javaCast object_ :: InputRobotFactory)) a1

get_j1_impl :: InputRobotFactory -> String -> IO (InputRobotInterface.InputRobotInterface)
get_j1_impl this name = do
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Getting Robot: " ++ name) this "getRobots")
        jpure ((javaCast (jio (ABHashtable.get ((jget (this).hashtable)) name)) :: InputRobotInterface.InputRobotInterface))

-- The Java overloads of get by their parameter count
class JArity_InputRobotFactory_get f_ where
    get :: f_
instance (JavaObjectClass this_, r_ ~ (ABHashtable.ABHashtable)) => JArity_InputRobotFactory_get (this_ -> IO r_) where
    get = get_j0
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (InputRobotInterface.InputRobotInterface)) => JArity_InputRobotFactory_get (this_ -> a1 -> IO r_) where
    get = get_j1


