local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
version = "1.1.7"
subversion = ""
L0_1 = {}
api_response = L0_1
L0_1 = "1.1.9"
L1_1 = false
L2_1 = 12
L3_1 = true
L4_1 = Citizen
L4_1 = L4_1.CreateThread
function L5_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = Wait
  L1_2 = 2000
  L0_2(L1_2)
  L0_2 = false
  L1_2 = 0
  L2_2 = print
  L3_2 = "^2["
  L4_2 = GetCurrentResourceName
  L4_2 = L4_2()
  L5_2 = "] Authenticated! Support discord: https://discord.gg/U5YDgbh^7 ^3[v"
  L6_2 = version
  L7_2 = subversion
  L8_2 = "] ^7"
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
  L2_2(L3_2)
  while not L0_2 do
    L1_2 = L1_2 + 1
    L2_2 = PerformHttpRequest
    L3_2 = "http://projetocharmoso.com:3000/api/check-version-v2?script="
    L4_2 = L2_1
    L5_2 = "&version="
    L6_2 = version
    L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
    function L4_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
      if 200 == A0_3 and A1_3 then
        L4_3 = true
        L0_2 = L4_3
        L4_3 = json
        L4_3 = L4_3.decode
        L5_3 = A1_3
        L4_3 = L4_3(L5_3)
        api_response = L4_3
        L4_3 = api_response
        L4_3 = L4_3.has_update
        if true == L4_3 then
          L4_3 = print
          L5_3 = "^4["
          L6_3 = GetCurrentResourceName
          L6_3 = L6_3()
          L7_3 = "] An update is available, download it in your keymaster^7 ^3[v"
          L8_3 = api_response
          L8_3 = L8_3.latest_version
          L9_3 = "]^7"
          L5_3 = L5_3 .. L6_3 .. L7_3 .. L8_3 .. L9_3
          L4_3(L5_3)
          L4_3 = api_response
          L4_3 = L4_3.update_message
          if L4_3 then
            L4_3 = print
            L5_3 = "^4"
            L6_3 = api_response
            L6_3 = L6_3.update_message
            L7_3 = "^7"
            L5_3 = L5_3 .. L6_3 .. L7_3
            L4_3(L5_3)
          else
            L4_3 = print
            L5_3 = "^4["
            L6_3 = GetCurrentResourceName
            L6_3 = L6_3()
            L7_3 = "] For the complete changelog, visit our Discord: https://discord.gg/U5YDgbh^7"
            L5_3 = L5_3 .. L6_3 .. L7_3
            L4_3(L5_3)
          end
        end
      end
    end
    L5_2 = "GET"
    L6_2 = ""
    L7_2 = {}
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    if false == L0_2 and L1_2 > 5 then
      break
    end
    L2_2 = Wait
    L3_2 = 10000
    L2_2(L3_2)
  end
end
L4_1(L5_1)
L4_1 = Utils
if not L4_1 then
  L4_1 = exports
  L4_1 = L4_1.jon_utils
  L5_1 = L4_1
  L4_1 = L4_1.GetUtils
  L4_1 = L4_1(L5_1)
end
Utils = L4_1
L4_1 = {}
L5_1 = {}
L6_1 = {}
L7_1 = {}
L8_1 = {}
L9_1 = nil
L10_1 = {}
L11_1 = "swamp"
L12_1 = "lake"
L13_1 = "sea"
L14_1 = "river"
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L10_1[4] = L14_1
L11_1 = {}
L11_1[1] = "common"
L11_1[2] = "uncommon"
L11_1[3] = "rare"
L11_1[4] = "legendary"
L11_1[5] = "mythic"
L12_1 = {}
L13_1 = {}
L14_1 = "rod"
L15_1 = "hook"
L16_1 = "line"
L17_1 = "bait"
L18_1 = "reel"
L13_1[1] = L14_1
L13_1[2] = L15_1
L13_1[3] = L16_1
L13_1[4] = L17_1
L13_1[5] = L18_1
L14_1 = AddEventHandler
L15_1 = "playerDropped"
function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = source
  L2_2 = L6_1
  L2_2 = L2_2[L1_2]
  if L2_2 then
    L2_2 = "UPDATE `fishing_simulator_available_contracts` SET progress = NULL WHERE id = @id;"
    L3_2 = Utils
    L3_2 = L3_2.Database
    L3_2 = L3_2.execute
    L4_2 = L2_2
    L5_2 = {}
    L6_2 = L6_1
    L6_2 = L6_2[L1_2]
    L6_2 = L6_2.id
    L5_2["@id"] = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = L6_1
    L3_2[L1_2] = nil
  end
  L2_2 = L7_1
  L2_2 = L2_2[L1_2]
  if L2_2 then
    L2_2 = "UPDATE `fishing_simulator_available_dives` SET progress = NULL WHERE id = @id;"
    L3_2 = Utils
    L3_2 = L3_2.Database
    L3_2 = L3_2.execute
    L4_2 = L2_2
    L5_2 = {}
    L6_2 = L7_1
    L6_2 = L6_2[L1_2]
    L6_2 = L6_2.id
    L5_2["@id"] = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = L7_1
    L3_2[L1_2] = nil
  end
  L2_2 = L5_1
  L2_2[L1_2] = nil
end
L14_1(L15_1, L16_1)
function L14_1()
  local L0_2, L1_2
  L0_2 = Citizen
  L0_2 = L0_2.CreateThreadNow
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3
    while true do
      L0_3 = math
      L0_3 = L0_3.random
      L1_3 = 1
      L2_3 = Config
      L2_3 = L2_3.available_contracts
      L2_3 = L2_3.contracts
      L2_3 = #L2_3
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = Config
      L1_3 = L1_3.available_contracts
      L1_3 = L1_3.contracts
      L1_3 = L1_3[L0_3]
      L2_3 = nil
      L3_3 = nil
      L4_3 = L1_3.reward
      L4_3 = L4_3.money_min
      if L4_3 then
        L4_3 = math
        L4_3 = L4_3.random
        L5_3 = L1_3.reward
        L5_3 = L5_3.money_min
        L6_3 = L1_3.reward
        L6_3 = L6_3.money_max
        L4_3 = L4_3(L5_3, L6_3)
        L2_3 = L4_3
      else
        L4_3 = json
        L4_3 = L4_3.encode
        L5_3 = L1_3.reward
        L4_3 = L4_3(L5_3)
        L3_3 = L4_3
      end
      L4_3 = "SELECT COUNT(id) as qtd FROM fishing_simulator_available_contracts"
      L5_3 = Utils
      L5_3 = L5_3.Database
      L5_3 = L5_3.fetchAll
      L6_3 = L4_3
      L7_3 = {}
      L5_3 = L5_3(L6_3, L7_3)
      L5_3 = L5_3[1]
      L5_3 = L5_3.qtd
      L6_3 = tonumber
      L7_3 = L5_3
      L6_3 = L6_3(L7_3)
      L7_3 = Config
      L7_3 = L7_3.available_contracts
      L7_3 = L7_3.definitions
      L7_3 = L7_3.max_contracts
      if L6_3 >= L7_3 then
        L6_3 = "SELECT MIN(id) as min FROM fishing_simulator_available_contracts WHERE progress IS NULL"
        L7_3 = Utils
        L7_3 = L7_3.Database
        L7_3 = L7_3.fetchAll
        L8_3 = L6_3
        L9_3 = {}
        L7_3 = L7_3(L8_3, L9_3)
        L7_3 = L7_3[1]
        L7_3 = L7_3.min
        L8_3 = "DELETE FROM `fishing_simulator_available_contracts` WHERE id = @id;"
        L9_3 = Utils
        L9_3 = L9_3.Database
        L9_3 = L9_3.execute
        L10_3 = L8_3
        L11_3 = {}
        L11_3["@id"] = L7_3
        L9_3(L10_3, L11_3)
      end
      L6_3 = Config
      L6_3 = L6_3.delivery_locations
      L7_3 = math
      L7_3 = L7_3.random
      L8_3 = Config
      L8_3 = L8_3.delivery_locations
      L8_3 = #L8_3
      L7_3 = L7_3(L8_3)
      L6_3 = L6_3[L7_3]
      L7_3 = "INSERT INTO `fishing_simulator_available_contracts` (name, description, image, required_items, money_reward, item_reward, delivery_location, timestamp) VALUE (@name, @description, @image, @required_items, @money_reward, @item_reward, @delivery_location, @timestamp)"
      L8_3 = Utils
      L8_3 = L8_3.Database
      L8_3 = L8_3.execute
      L9_3 = L7_3
      L10_3 = {}
      L11_3 = L1_3.name
      L10_3["@name"] = L11_3
      L11_3 = L1_3.description
      L10_3["@description"] = L11_3
      L11_3 = L1_3.image
      L10_3["@image"] = L11_3
      L11_3 = json
      L11_3 = L11_3.encode
      L12_3 = L1_3.required_items
      L11_3 = L11_3(L12_3)
      L10_3["@required_items"] = L11_3
      L10_3["@money_reward"] = L2_3
      L10_3["@item_reward"] = L3_3
      L11_3 = json
      L11_3 = L11_3.encode
      L12_3 = L6_3
      L11_3 = L11_3(L12_3)
      L10_3["@delivery_location"] = L11_3
      L11_3 = os
      L11_3 = L11_3.time
      L11_3 = L11_3()
      L10_3["@timestamp"] = L11_3
      L8_3(L9_3, L10_3)
      L8_3 = Utils
      L8_3 = L8_3.Framework
      L8_3 = L8_3.getPlayers
      L8_3 = L8_3()
      if not L8_3 then
        L8_3 = {}
      end
      L9_3 = pairs
      L10_3 = L8_3
      L9_3, L10_3, L11_3, L12_3 = L9_3(L10_3)
      for L13_3, L14_3 in L9_3, L10_3, L11_3, L12_3 do
        L15_3 = L5_1
        L15_3 = L15_3[L14_3]
        if L15_3 then
          L15_3 = openUI
          L16_3 = L14_3
          L17_3 = true
          L15_3(L16_3, L17_3)
          L15_3 = Citizen
          L15_3 = L15_3.Wait
          L16_3 = 100
          L15_3(L16_3)
        end
      end
      L9_3 = Wait
      L10_3 = Config
      L10_3 = L10_3.available_contracts
      L10_3 = L10_3.definitions
      L10_3 = L10_3.time_to_new_contracts
      L10_3 = 60000 * L10_3
      L9_3(L10_3)
    end
  end
  L0_2(L1_2)
end
generateFisherAvailableContractsThread = L14_1
function L14_1()
  local L0_2, L1_2
  L0_2 = Citizen
  L0_2 = L0_2.CreateThreadNow
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3
    while true do
      L0_3 = math
      L0_3 = L0_3.random
      L1_3 = 1
      L2_3 = Config
      L2_3 = L2_3.available_dives
      L2_3 = L2_3.dives
      L2_3 = #L2_3
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = Config
      L1_3 = L1_3.available_dives
      L1_3 = L1_3.dives
      L1_3 = L1_3[L0_3]
      L2_3 = nil
      L3_3 = nil
      L4_3 = L1_3.reward
      L4_3 = L4_3.money_min
      if L4_3 then
        L4_3 = math
        L4_3 = L4_3.random
        L5_3 = L1_3.reward
        L5_3 = L5_3.money_min
        L6_3 = L1_3.reward
        L6_3 = L6_3.money_max
        L4_3 = L4_3(L5_3, L6_3)
        L2_3 = L4_3
      else
        L4_3 = json
        L4_3 = L4_3.encode
        L5_3 = L1_3.reward
        L4_3 = L4_3(L5_3)
        L3_3 = L4_3
      end
      L4_3 = "SELECT COUNT(id) as qtd FROM fishing_simulator_available_dives"
      L5_3 = Utils
      L5_3 = L5_3.Database
      L5_3 = L5_3.fetchAll
      L6_3 = L4_3
      L7_3 = {}
      L5_3 = L5_3(L6_3, L7_3)
      L5_3 = L5_3[1]
      L5_3 = L5_3.qtd
      L6_3 = tonumber
      L7_3 = L5_3
      L6_3 = L6_3(L7_3)
      L7_3 = Config
      L7_3 = L7_3.available_dives
      L7_3 = L7_3.definitions
      L7_3 = L7_3.max_dives
      if L6_3 >= L7_3 then
        L6_3 = "SELECT MIN(id) as min FROM fishing_simulator_available_dives WHERE progress IS NULL"
        L7_3 = Utils
        L7_3 = L7_3.Database
        L7_3 = L7_3.fetchAll
        L8_3 = L6_3
        L9_3 = {}
        L7_3 = L7_3(L8_3, L9_3)
        L7_3 = L7_3[1]
        L7_3 = L7_3.min
        L8_3 = "DELETE FROM `fishing_simulator_available_dives` WHERE id = @id;"
        L9_3 = Utils
        L9_3 = L9_3.Database
        L9_3 = L9_3.execute
        L10_3 = L8_3
        L11_3 = {}
        L11_3["@id"] = L7_3
        L9_3(L10_3, L11_3)
      end
      L6_3 = Config
      L6_3 = L6_3.dives_locations
      L7_3 = math
      L7_3 = L7_3.random
      L8_3 = Config
      L8_3 = L8_3.dives_locations
      L8_3 = #L8_3
      L7_3 = L7_3(L8_3)
      L6_3 = L6_3[L7_3]
      L7_3 = "INSERT INTO `fishing_simulator_available_dives` (name, description, image, money_reward, item_reward, dive_location, timestamp) VALUE (@name, @description, @image, @money_reward, @item_reward, @dive_location, @timestamp)"
      L8_3 = Utils
      L8_3 = L8_3.Database
      L8_3 = L8_3.execute
      L9_3 = L7_3
      L10_3 = {}
      L11_3 = L1_3.name
      L10_3["@name"] = L11_3
      L11_3 = L1_3.description
      L10_3["@description"] = L11_3
      L11_3 = L1_3.image
      L10_3["@image"] = L11_3
      L10_3["@money_reward"] = L2_3
      L10_3["@item_reward"] = L3_3
      L11_3 = json
      L11_3 = L11_3.encode
      L12_3 = L6_3
      L11_3 = L11_3(L12_3)
      L10_3["@dive_location"] = L11_3
      L11_3 = os
      L11_3 = L11_3.time
      L11_3 = L11_3()
      L10_3["@timestamp"] = L11_3
      L8_3(L9_3, L10_3)
      L8_3 = Utils
      L8_3 = L8_3.Framework
      L8_3 = L8_3.getPlayers
      L8_3 = L8_3()
      if not L8_3 then
        L8_3 = {}
      end
      L9_3 = pairs
      L10_3 = L8_3
      L9_3, L10_3, L11_3, L12_3 = L9_3(L10_3)
      for L13_3, L14_3 in L9_3, L10_3, L11_3, L12_3 do
        L15_3 = L5_1
        L15_3 = L15_3[L14_3]
        if L15_3 then
          L15_3 = openUI
          L16_3 = L14_3
          L17_3 = true
          L15_3(L16_3, L17_3)
          L15_3 = Citizen
          L15_3 = L15_3.Wait
          L16_3 = 100
          L15_3(L16_3)
        end
      end
      L9_3 = Wait
      L10_3 = Config
      L10_3 = L10_3.available_dives
      L10_3 = L10_3.definitions
      L10_3 = L10_3.time_to_new_dives
      L10_3 = 60000 * L10_3
      L9_3(L10_3)
    end
  end
  L0_2(L1_2)
end
generateFisherAvailableDivesThread = L14_1
function L14_1()
  local L0_2, L1_2
  L0_2 = Citizen
  L0_2 = L0_2.CreateThreadNow
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    while true do
      L0_3 = "SELECT * FROM `fishing_simulator_properties`"
      L1_3 = Utils
      L1_3 = L1_3.Database
      L1_3 = L1_3.fetchAll
      L2_3 = L0_3
      L1_3 = L1_3(L2_3)
      L2_3 = pairs
      L3_3 = L1_3
      L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3)
      for L6_3, L7_3 in L2_3, L3_3, L4_3, L5_3 do
        L8_3 = L7_3.property_condition
        if L8_3 < 1 then
          L8_3 = "DELETE from `fishing_simulator_properties` WHERE id = @id"
          L9_3 = Utils
          L9_3 = L9_3.Database
          L9_3 = L9_3.execute
          L10_3 = L8_3
          L11_3 = {}
          L12_3 = L7_3.id
          L11_3["@id"] = L12_3
          L9_3(L10_3, L11_3)
        else
          L8_3 = L7_3.property_condition
          if L8_3 < 10 then
            L8_3 = Utils
            L8_3 = L8_3.Framework
            L8_3 = L8_3.getPlayerSource
            L9_3 = L7_3.user_id
            L8_3 = L8_3(L9_3)
            if L8_3 then
              L9_3 = Config
              L9_3 = L9_3.available_items_store
              L9_3 = L9_3.property
              L10_3 = L7_3.property
              L9_3 = L9_3[L10_3]
              if L9_3 then
                L10_3 = TriggerClientEvent
                L11_3 = "jon_fishing_simulator:Notify"
                L12_3 = L8_3
                L13_3 = "error"
                L14_3 = Utils
                L14_3 = L14_3.translate
                L15_3 = "property_needs_repair"
                L14_3 = L14_3(L15_3)
                L15_3 = L14_3
                L14_3 = L14_3.format
                L16_3 = L9_3.name
                L14_3, L15_3, L16_3 = L14_3(L15_3, L16_3)
                L10_3(L11_3, L12_3, L13_3, L14_3, L15_3, L16_3)
              end
            end
            L9_3 = " UPDATE `fishing_simulator_properties` SET property_condition = property_condition - 1 WHERE id = @id"
            L10_3 = Utils
            L10_3 = L10_3.Database
            L10_3 = L10_3.execute
            L11_3 = L9_3
            L12_3 = {}
            L13_3 = L7_3.id
            L12_3["@id"] = L13_3
            L10_3(L11_3, L12_3)
          else
            L8_3 = " UPDATE `fishing_simulator_properties` SET property_condition = property_condition - 1 WHERE id = @id"
            L9_3 = Utils
            L9_3 = L9_3.Database
            L9_3 = L9_3.execute
            L10_3 = L8_3
            L11_3 = {}
            L12_3 = L7_3.id
            L11_3["@id"] = L12_3
            L9_3(L10_3, L11_3)
          end
        end
      end
      L2_3 = Wait
      L3_3 = Config
      L3_3 = L3_3.time_degradate_property
      L3_3 = 60000 * L3_3
      L2_3(L3_3)
    end
  end
  L0_2(L1_2)
end
processPropertyDegradation = L14_1
function L14_1()
  local L0_2, L1_2
  L0_2 = Citizen
  L0_2 = L0_2.CreateThreadNow
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L0_3 = Config
    L0_3 = L0_3.loans
    L0_3 = L0_3.payment_interval_hours
    L0_3 = L0_3 * 3600
    while true do
      L1_3 = "SELECT * FROM fishing_simulator_loans"
      L2_3 = Utils
      L2_3 = L2_3.Database
      L2_3 = L2_3.fetchAll
      L3_3 = L1_3
      L4_3 = {}
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = pairs
      L4_3 = L2_3
      L3_3, L4_3, L5_3, L6_3 = L3_3(L4_3)
      for L7_3, L8_3 in L3_3, L4_3, L5_3, L6_3 do
        L9_3 = L8_3.timer
        L9_3 = L9_3 + L0_3
        L10_3 = os
        L10_3 = L10_3.time
        L10_3 = L10_3()
        if L9_3 < L10_3 then
          L9_3 = Utils
          L9_3 = L9_3.Framework
          L9_3 = L9_3.getPlayerSource
          L10_3 = L8_3.user_id
          L9_3 = L9_3(L10_3)
          L10_3 = tryGetFisherMoney
          L11_3 = L8_3.user_id
          L12_3 = L8_3.day_cost
          L10_3 = L10_3(L11_3, L12_3)
          if L10_3 then
            L10_3 = L8_3.remaining_amount
            L11_3 = L8_3.taxes_on_day
            L10_3 = L10_3 - L11_3
            if L10_3 > 0 then
              L11_3 = "UPDATE `fishing_simulator_loans` SET remaining_amount = @remaining_amount, timer = @timer WHERE id = @id"
              L12_3 = Utils
              L12_3 = L12_3.Database
              L12_3 = L12_3.execute
              L13_3 = L11_3
              L14_3 = {}
              L14_3.remaining_amount = L10_3
              L15_3 = os
              L15_3 = L15_3.time
              L15_3 = L15_3()
              L14_3.timer = L15_3
              L15_3 = L8_3.id
              L14_3["@id"] = L15_3
              L12_3(L13_3, L14_3)
            else
              L11_3 = "DELETE FROM `fishing_simulator_loans` WHERE id = @id;"
              L12_3 = Utils
              L12_3 = L12_3.Database
              L12_3 = L12_3.execute
              L13_3 = L11_3
              L14_3 = {}
              L15_3 = L8_3.id
              L14_3["@id"] = L15_3
              L12_3(L13_3, L14_3)
            end
          elseif L9_3 then
            L10_3 = TriggerClientEvent
            L11_3 = "jon_fishing_simulator:Notify"
            L12_3 = L9_3
            L13_3 = "info"
            L14_3 = Utils
            L14_3 = L14_3.translate
            L15_3 = "no_loan_money"
            L14_3, L15_3 = L14_3(L15_3)
            L10_3(L11_3, L12_3, L13_3, L14_3, L15_3)
            L10_3 = deleteAllUserData
            L11_3 = L8_3.user_id
            L10_3(L11_3)
          else
            L10_3 = "UPDATE `fishing_simulator_users` SET loan_notify = 1 WHERE user_id = @user_id"
            L11_3 = Utils
            L11_3 = L11_3.Database
            L11_3 = L11_3.execute
            L12_3 = L10_3
            L13_3 = {}
            L14_3 = L8_3.user_id
            L13_3["@user_id"] = L14_3
            L11_3(L12_3, L13_3)
          end
          if L9_3 then
            L10_3 = L5_1
            L10_3 = L10_3[L9_3]
            if L10_3 then
              L10_3 = openUI
              L11_3 = L9_3
              L12_3 = true
              L10_3(L11_3, L12_3)
            end
          end
          L10_3 = Citizen
          L10_3 = L10_3.Wait
          L11_3 = 100
          L10_3(L11_3)
        end
      end
      L3_3 = Citizen
      L3_3 = L3_3.Wait
      L4_3 = 300000
      L3_3(L4_3)
    end
  end
  L0_2(L1_2)
end
updateLoansThread = L14_1
function L14_1()
  local L0_2, L1_2
  L0_2 = Citizen
  L0_2 = L0_2.CreateThreadNow
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3
    while true do
      L0_3 = "SELECT * FROM `fishing_simulator_tournaments` WHERE timestamp <= @current_time AND notified = 0"
      L1_3 = Utils
      L1_3 = L1_3.Database
      L1_3 = L1_3.fetchAll
      L2_3 = L0_3
      L3_3 = {}
      L4_3 = os
      L4_3 = L4_3.time
      L4_3 = L4_3()
      L3_3["@current_time"] = L4_3
      L1_3 = L1_3(L2_3, L3_3)
      L1_3 = L1_3[1]
      if L1_3 then
        L2_3 = "UPDATE `fishing_simulator_tournaments` SET notified = 1 WHERE id = @tournament_id"
        L3_3 = Utils
        L3_3 = L3_3.Database
        L3_3 = L3_3.execute
        L4_3 = L2_3
        L5_3 = {}
        L6_3 = L1_3.id
        L5_3["@tournament_id"] = L6_3
        L3_3(L4_3, L5_3)
        L3_3 = "SELECT user_id FROM `fishing_simulator_tournaments_users` WHERE tournament_id = @tournament_id"
        L4_3 = Utils
        L4_3 = L4_3.Database
        L4_3 = L4_3.fetchAll
        L5_3 = L3_3
        L6_3 = {}
        L7_3 = L1_3.id
        L6_3["@tournament_id"] = L7_3
        L4_3 = L4_3(L5_3, L6_3)
        L5_3 = Utils
        L5_3 = L5_3.Table
        L5_3 = L5_3.tableLength
        L6_3 = L4_3
        L5_3 = L5_3(L6_3)
        L6_3 = Config
        L6_3 = L6_3.fishing_tournaments
        L6_3 = L6_3.min_participants
        if L5_3 >= L6_3 then
          L5_3 = ipairs
          L6_3 = L4_3
          L5_3, L6_3, L7_3, L8_3 = L5_3(L6_3)
          for L9_3, L10_3 in L5_3, L6_3, L7_3, L8_3 do
            L11_3 = Utils
            L11_3 = L11_3.Framework
            L11_3 = L11_3.getPlayerSource
            L12_3 = L10_3.user_id
            L11_3 = L11_3(L12_3)
            if L11_3 then
              L12_3 = TriggerClientEvent
              L13_3 = "jon_fishing_simulator:createTournamentBlip"
              L14_3 = L11_3
              L15_3 = json
              L15_3 = L15_3.decode
              L16_3 = L1_3.location
              L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3 = L15_3(L16_3)
              L12_3(L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3)
              L12_3 = TriggerClientEvent
              L13_3 = "jon_fishing_simulator:Notify"
              L14_3 = L11_3
              L15_3 = "success"
              L16_3 = Utils
              L16_3 = L16_3.translate
              L17_3 = "tournament_started"
              L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3 = L16_3(L17_3)
              L12_3(L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3)
            end
          end
          L9_1 = L1_3
          L5_3 = Wait
          L6_3 = Config
          L6_3 = L6_3.fishing_tournaments
          L6_3 = L6_3.event_duration
          L6_3 = 60000 * L6_3
          L5_3(L6_3)
          L5_3 = "SELECT user_id, catches FROM `fishing_simulator_tournaments_users` WHERE tournament_id = @tournament_id order by catches desc"
          L6_3 = Utils
          L6_3 = L6_3.Database
          L6_3 = L6_3.fetchAll
          L7_3 = L5_3
          L8_3 = {}
          L9_3 = L1_3.id
          L8_3["@tournament_id"] = L9_3
          L6_3 = L6_3(L7_3, L8_3)
          L7_3 = ipairs
          L8_3 = L6_3
          L7_3, L8_3, L9_3, L10_3 = L7_3(L8_3)
          for L11_3, L12_3 in L7_3, L8_3, L9_3, L10_3 do
            L13_3 = Utils
            L13_3 = L13_3.Framework
            L13_3 = L13_3.getPlayerSource
            L14_3 = L12_3.user_id
            L13_3 = L13_3(L14_3)
            if L13_3 then
              L14_3 = TriggerClientEvent
              L15_3 = "jon_fishing_simulator:removeTournamentBlip"
              L16_3 = L13_3
              L17_3 = json
              L17_3 = L17_3.decode
              L18_3 = L1_3.location
              L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3 = L17_3(L18_3)
              L14_3(L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3)
              L14_3 = TriggerClientEvent
              L15_3 = "jon_fishing_simulator:Notify"
              L16_3 = L13_3
              L17_3 = "success"
              L18_3 = Utils
              L18_3 = L18_3.translate
              L19_3 = "tournament_ended"
              L18_3, L19_3, L20_3, L21_3, L22_3, L23_3 = L18_3(L19_3)
              L14_3(L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3)
            end
            L14_3 = Config
            L14_3 = L14_3.fishing_tournaments
            L14_3 = L14_3.prizes
            L14_3 = L14_3[L11_3]
            if L14_3 then
              L15_3 = ""
              L16_3 = L14_3.money
              if L16_3 then
                L16_3 = giveFisherMoney
                L17_3 = L12_3.user_id
                L18_3 = L14_3.money
                L19_3 = true
                L16_3(L17_3, L18_3, L19_3)
                L16_3 = L15_3
                L17_3 = L14_3.money
                L16_3 = L16_3 .. L17_3
                L15_3 = L16_3
              end
              L16_3 = L14_3.exp
              if L16_3 then
                L16_3 = giveplayerXp
                L17_3 = L12_3.user_id
                L18_3 = L14_3.exp
                L16_3(L17_3, L18_3)
                if "" ~= L15_3 then
                  L16_3 = L15_3
                  L17_3 = " + "
                  L16_3 = L16_3 .. L17_3
                  L15_3 = L16_3
                end
                L16_3 = L15_3
                L17_3 = L14_3.exp
                L18_3 = " "
                L19_3 = Utils
                L19_3 = L19_3.translate
                L20_3 = "exp"
                L19_3 = L19_3(L20_3)
                L16_3 = L16_3 .. L17_3 .. L18_3 .. L19_3
                L15_3 = L16_3
              end
              L16_3 = L14_3.item
              if L16_3 then
                L16_3 = L14_3.item
                L16_3 = L16_3.label
                if L16_3 then
                  L16_3 = L14_3.item
                  L16_3 = L16_3.amount
                  if L16_3 and L13_3 then
                    L16_3 = Utils
                    L16_3 = L16_3.Framework
                    L16_3 = L16_3.givePlayerItem
                    L17_3 = L13_3
                    L18_3 = L14_3.item
                    L18_3 = L18_3.label
                    L19_3 = L14_3.item
                    L19_3 = L19_3.amount
                    L16_3 = L16_3(L17_3, L18_3, L19_3)
                    if not L16_3 then
                      L16_3 = TriggerClientEvent
                      L17_3 = "jon_fishing_simulator:Notify"
                      L18_3 = L13_3
                      L19_3 = "success"
                      L20_3 = Utils
                      L20_3 = L20_3.translate
                      L21_3 = "cant_carry_item"
                      L20_3, L21_3, L22_3, L23_3 = L20_3(L21_3)
                      L16_3(L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3)
                    end
                    if "" ~= L15_3 then
                      L16_3 = L15_3
                      L17_3 = " + "
                      L16_3 = L16_3 .. L17_3
                      L15_3 = L16_3
                    end
                    L16_3 = L15_3
                    L17_3 = L14_3.item
                    L17_3 = L17_3.amount
                    L18_3 = "x "
                    L19_3 = L14_3.item
                    L19_3 = L19_3.display_name
                    L16_3 = L16_3 .. L17_3 .. L18_3 .. L19_3
                    L15_3 = L16_3
                  end
                end
              end
              if L13_3 then
                L16_3 = TriggerClientEvent
                L17_3 = "jon_fishing_simulator:Notify"
                L18_3 = L13_3
                L19_3 = "success"
                L20_3 = Utils
                L20_3 = L20_3.translate
                L21_3 = "tournament_prize_received"
                L20_3 = L20_3(L21_3)
                L21_3 = L20_3
                L20_3 = L20_3.format
                L22_3 = L11_3
                L23_3 = L15_3
                L20_3, L21_3, L22_3, L23_3 = L20_3(L21_3, L22_3, L23_3)
                L16_3(L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3)
              end
            elseif L13_3 then
              L15_3 = TriggerClientEvent
              L16_3 = "jon_fishing_simulator:Notify"
              L17_3 = L13_3
              L18_3 = "success"
              L19_3 = Utils
              L19_3 = L19_3.translate
              L20_3 = "tournament_prize_not_received"
              L19_3, L20_3, L21_3, L22_3, L23_3 = L19_3(L20_3)
              L15_3(L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3)
            end
          end
          L7_3 = nil
          L9_1 = L7_3
        else
          L5_3 = ipairs
          L6_3 = L4_3
          L5_3, L6_3, L7_3, L8_3 = L5_3(L6_3)
          for L9_3, L10_3 in L5_3, L6_3, L7_3, L8_3 do
            L11_3 = Utils
            L11_3 = L11_3.Framework
            L11_3 = L11_3.getPlayerSource
            L12_3 = L10_3.user_id
            L11_3 = L11_3(L12_3)
            if L11_3 then
              L12_3 = TriggerClientEvent
              L13_3 = "jon_fishing_simulator:removeTournamentBlip"
              L14_3 = L11_3
              L15_3 = json
              L15_3 = L15_3.decode
              L16_3 = L1_3.location
              L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3 = L15_3(L16_3)
              L12_3(L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3)
              L12_3 = TriggerClientEvent
              L13_3 = "jon_fishing_simulator:Notify"
              L14_3 = L11_3
              L15_3 = "error"
              L16_3 = Utils
              L16_3 = L16_3.translate
              L17_3 = "tournament_cancelled"
              L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3 = L16_3(L17_3)
              L12_3(L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3)
            end
            L12_3 = giveFisherMoney
            L13_3 = L10_3.user_id
            L14_3 = Config
            L14_3 = L14_3.fishing_tournaments
            L14_3 = L14_3.entry_fee
            L15_3 = true
            L12_3(L13_3, L14_3, L15_3)
          end
        end
      end
      L2_3 = Wait
      L3_3 = 60000
      L2_3(L3_3)
    end
  end
  L0_2(L1_2)
end
checkTournamentStarts = L14_1
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:getData"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:getData"
function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = source
  L2_2 = Wrapper
  L3_2 = L1_2
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = openUI
    L2_3 = L1_2
    L3_3 = false
    L1_3(L2_3, L3_3)
  end
  L2_2(L3_2, L4_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:getDataProperty"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:getDataProperty"
function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = source
  L2_2 = Wrapper
  L3_2 = L1_2
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = openPropertyUI
    L2_3 = L1_2
    L3_3 = A0_2
    L1_3(L2_3, L3_3)
  end
  L2_2(L3_2, L4_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:getDataStore"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:getDataStore"
function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = source
  L2_2 = Wrapper
  L3_2 = L1_2
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = openFishStoreUI
    L2_3 = L1_2
    L3_3 = A0_2
    L1_3(L2_3, L3_3)
  end
  L2_2(L3_2, L4_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:closeUI"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:closeUI"
function L16_1()
  local L0_2, L1_2
  L1_2 = source
  L0_2 = L5_1
  L0_2[L1_2] = nil
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:startContract"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:startContract"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L1_3 = "SELECT * FROM `fishing_simulator_available_contracts` WHERE id = @id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L5_3 = A1_2.contract_id
    L4_3["@id"] = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    L2_3 = L2_3[1]
    if not L2_3 then
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "contract_invalid"
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
      return
    end
    L3_3 = L2_3.progress
    if nil ~= L3_3 then
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "contract_someone_already_started"
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
      return
    end
    L4_3 = L2_2
    L3_3 = L6_1
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "contract_already_started"
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
      return
    end
    L4_3 = L2_2
    L3_3 = L6_1
    L3_3[L4_3] = L2_3
    L3_3 = "UPDATE `fishing_simulator_available_contracts` SET progress = @user_id WHERE id = @id"
    L4_3 = Utils
    L4_3 = L4_3.Database
    L4_3 = L4_3.execute
    L5_3 = L3_3
    L6_3 = {}
    L6_3["@user_id"] = A0_3
    L8_3 = L2_2
    L7_3 = L6_1
    L7_3 = L7_3[L8_3]
    L7_3 = L7_3.id
    L6_3["@id"] = L7_3
    L4_3(L5_3, L6_3)
    L4_3 = TriggerClientEvent
    L5_3 = "jon_fishing_simulator:Notify"
    L6_3 = L2_2
    L7_3 = "success"
    L8_3 = Utils
    L8_3 = L8_3.translate
    L9_3 = "contract_started"
    L8_3, L9_3 = L8_3(L9_3)
    L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
    L4_3 = TriggerClientEvent
    L5_3 = "jon_fishing_simulator:startContract"
    L6_3 = L2_2
    L7_3 = L2_3
    L4_3(L5_3, L6_3, L7_3)
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:finishContract"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:finishContract"
function L16_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = source
  L1_2 = Wrapper
  L2_2 = L0_2
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3
    L2_3 = L0_2
    L1_3 = L6_1
    L1_3 = L1_3[L2_3]
    if not L1_3 then
      return
    end
    L1_3 = GetPlayerPed
    L2_3 = L0_2
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      L2_3 = print
      L3_3 = "^8["
      L4_3 = GetCurrentResourceName
      L4_3 = L4_3()
      L5_3 = "] Source ped from user "
      L6_3 = A0_3
      L7_3 = " ("
      L8_3 = GetPlayerName
      L9_3 = L0_2
      L8_3 = L8_3(L9_3)
      L9_3 = ") not found.^7"
      L3_3 = L3_3 .. L4_3 .. L5_3 .. L6_3 .. L7_3 .. L8_3 .. L9_3
      L2_3(L3_3)
      return
    end
    L2_3 = json
    L2_3 = L2_3.decode
    L4_3 = L0_2
    L3_3 = L6_1
    L3_3 = L3_3[L4_3]
    L3_3 = L3_3.delivery_location
    L2_3 = L2_3(L3_3)
    L3_3 = table
    L3_3 = L3_3.unpack
    L4_3 = L2_3
    L3_3, L4_3, L5_3 = L3_3(L4_3)
    L6_3 = GetEntityCoords
    L7_3 = L1_3
    L6_3 = L6_3(L7_3)
    L7_3 = vector3
    L8_3 = L3_3
    L9_3 = L4_3
    L10_3 = L5_3
    L7_3 = L7_3(L8_3, L9_3, L10_3)
    L7_3 = L6_3 - L7_3
    L7_3 = #L7_3
    if L7_3 > 20.0 then
      L8_3 = print
      L9_3 = "^8["
      L10_3 = GetCurrentResourceName
      L10_3 = L10_3()
      L11_3 = "] Money exploit by user: "
      L12_3 = A0_3
      L13_3 = " ("
      L14_3 = GetPlayerName
      L15_3 = L0_2
      L14_3 = L14_3(L15_3)
      L15_3 = ").^7"
      L9_3 = L9_3 .. L10_3 .. L11_3 .. L12_3 .. L13_3 .. L14_3 .. L15_3
      L8_3(L9_3)
      L8_3 = Utils
      L8_3 = L8_3.Webhook
      L8_3 = L8_3.sendWebhookMessage
      L9_3 = WebhookURL
      L10_3 = Utils
      L10_3 = L10_3.translate
      L11_3 = "logs_exploit"
      L10_3 = L10_3(L11_3)
      L11_3 = L10_3
      L10_3 = L10_3.format
      L12_3 = "jon_fishing_simulator:finishContract"
      L13_3 = json
      L13_3 = L13_3.encode
      L14_3 = L6_3
      L13_3 = L13_3(L14_3)
      L14_3 = json
      L14_3 = L14_3.encode
      L16_3 = L0_2
      L15_3 = L6_1
      L15_3 = L15_3[L16_3]
      L14_3 = L14_3(L15_3)
      L15_3 = Utils
      L15_3 = L15_3.Framework
      L15_3 = L15_3.getPlayerIdLog
      L16_3 = L0_2
      L15_3 = L15_3(L16_3)
      L16_3 = os
      L16_3 = L16_3.date
      L17_3 = [[

[]]
      L18_3 = Utils
      L18_3 = L18_3.translate
      L19_3 = "logs_date"
      L18_3 = L18_3(L19_3)
      L19_3 = "]: %d/%m/%Y ["
      L20_3 = Utils
      L20_3 = L20_3.translate
      L21_3 = "logs_hour"
      L20_3 = L20_3(L21_3)
      L21_3 = "]: %H:%M:%S"
      L17_3 = L17_3 .. L18_3 .. L19_3 .. L20_3 .. L21_3
      L16_3 = L16_3(L17_3)
      L15_3 = L15_3 .. L16_3
      L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3 = L10_3(L11_3, L12_3, L13_3, L14_3, L15_3)
      L8_3(L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3)
      return
    end
    L8_3 = json
    L8_3 = L8_3.decode
    L10_3 = L0_2
    L9_3 = L6_1
    L9_3 = L9_3[L10_3]
    L9_3 = L9_3.required_items
    L8_3 = L8_3(L9_3)
    L9_3 = ""
    L10_3 = false
    L11_3 = pairs
    L12_3 = L8_3
    L11_3, L12_3, L13_3, L14_3 = L11_3(L12_3)
    for L15_3, L16_3 in L11_3, L12_3, L13_3, L14_3 do
      L17_3 = Utils
      L17_3 = L17_3.Framework
      L17_3 = L17_3.playerHasItem
      L18_3 = L0_2
      L19_3 = L16_3.name
      L20_3 = L16_3.amount
      L17_3 = L17_3(L18_3, L19_3, L20_3)
      if not L17_3 then
        L10_3 = true
        if "" == L9_3 then
          L17_3 = L16_3.amount
          L18_3 = "x "
          L19_3 = L16_3.display_name
          L17_3 = L17_3 .. L18_3 .. L19_3
          L9_3 = L17_3
        else
          L17_3 = L9_3
          L18_3 = ", "
          L19_3 = L16_3.amount
          L20_3 = "x "
          L21_3 = L16_3.display_name
          L17_3 = L17_3 .. L18_3 .. L19_3 .. L20_3 .. L21_3
          L9_3 = L17_3
        end
      end
    end
    if L10_3 then
      L11_3 = TriggerClientEvent
      L12_3 = "jon_fishing_simulator:Notify"
      L13_3 = L0_2
      L14_3 = "error"
      L15_3 = Utils
      L15_3 = L15_3.translate
      L16_3 = "contract_not_enough_items"
      L15_3 = L15_3(L16_3)
      L16_3 = L15_3
      L15_3 = L15_3.format
      L17_3 = L9_3
      L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3 = L15_3(L16_3, L17_3)
      L11_3(L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3)
      return
    end
    L11_3 = pairs
    L12_3 = L8_3
    L11_3, L12_3, L13_3, L14_3 = L11_3(L12_3)
    for L15_3, L16_3 in L11_3, L12_3, L13_3, L14_3 do
      L17_3 = Utils
      L17_3 = L17_3.Framework
      L17_3 = L17_3.getPlayerItem
      L18_3 = L0_2
      L19_3 = L16_3.name
      L20_3 = L16_3.amount
      L17_3(L18_3, L19_3, L20_3)
    end
    L12_3 = L0_2
    L11_3 = L6_1
    L11_3 = L11_3[L12_3]
    L11_3 = L11_3.money_reward
    if L11_3 then
      L11_3 = giveFisherMoney
      L12_3 = A0_3
      L14_3 = L0_2
      L13_3 = L6_1
      L13_3 = L13_3[L14_3]
      L13_3 = L13_3.money_reward
      L14_3 = true
      L11_3(L12_3, L13_3, L14_3)
      L11_3 = TriggerClientEvent
      L12_3 = "jon_fishing_simulator:Notify"
      L13_3 = L0_2
      L14_3 = "success"
      L15_3 = Utils
      L15_3 = L15_3.translate
      L16_3 = "contract_received_money"
      L15_3 = L15_3(L16_3)
      L16_3 = L15_3
      L15_3 = L15_3.format
      L18_3 = L0_2
      L17_3 = L6_1
      L17_3 = L17_3[L18_3]
      L17_3 = L17_3.money_reward
      L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3 = L15_3(L16_3, L17_3)
      L11_3(L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3)
    else
      L11_3 = json
      L11_3 = L11_3.decode
      L13_3 = L0_2
      L12_3 = L6_1
      L12_3 = L12_3[L13_3]
      L12_3 = L12_3.item_reward
      L11_3 = L11_3(L12_3)
      L12_3 = Utils
      L12_3 = L12_3.Framework
      L12_3 = L12_3.givePlayerItem
      L13_3 = L0_2
      L14_3 = L11_3.item
      L15_3 = L11_3.amount
      L12_3 = L12_3(L13_3, L14_3, L15_3)
      if L12_3 then
        L12_3 = TriggerClientEvent
        L13_3 = "jon_fishing_simulator:Notify"
        L14_3 = L0_2
        L15_3 = "success"
        L16_3 = Utils
        L16_3 = L16_3.translate
        L17_3 = "contract_received_item"
        L16_3 = L16_3(L17_3)
        L17_3 = L16_3
        L16_3 = L16_3.format
        L18_3 = L11_3.amount
        L19_3 = L11_3.display_name
        L16_3, L17_3, L18_3, L19_3, L20_3, L21_3 = L16_3(L17_3, L18_3, L19_3)
        L12_3(L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3)
      else
        L12_3 = TriggerClientEvent
        L13_3 = "jon_fishing_simulator:Notify"
        L14_3 = L0_2
        L15_3 = "error"
        L16_3 = Utils
        L16_3 = L16_3.translate
        L17_3 = "contract_received_item_error"
        L16_3 = L16_3(L17_3)
        L17_3 = L16_3
        L16_3 = L16_3.format
        L18_3 = L11_3.amount
        L19_3 = L11_3.display_name
        L16_3, L17_3, L18_3, L19_3, L20_3, L21_3 = L16_3(L17_3, L18_3, L19_3)
        L12_3(L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3)
        return
      end
    end
    L11_3 = "UPDATE `fishing_simulator_users` SET total_deliveries = total_deliveries + 1 WHERE user_id = @user_id"
    L12_3 = Utils
    L12_3 = L12_3.Database
    L12_3 = L12_3.execute
    L13_3 = L11_3
    L14_3 = {}
    L14_3["@user_id"] = A0_3
    L12_3(L13_3, L14_3)
    L12_3 = "DELETE FROM `fishing_simulator_available_contracts` WHERE id = @id"
    L13_3 = Utils
    L13_3 = L13_3.Database
    L13_3 = L13_3.execute
    L14_3 = L12_3
    L15_3 = {}
    L17_3 = L0_2
    L16_3 = L6_1
    L16_3 = L16_3[L17_3]
    L16_3 = L16_3.id
    L15_3["@id"] = L16_3
    L13_3(L14_3, L15_3)
    L13_3 = TriggerClientEvent
    L14_3 = "jon_fishing_simulator:cancelContract"
    L15_3 = L0_2
    L13_3(L14_3, L15_3)
    L14_3 = L0_2
    L13_3 = L6_1
    L13_3[L14_3] = nil
  end
  L1_2(L2_2, L3_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:cancelContract"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:cancelContract"
function L16_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = source
  L1_2 = Wrapper
  L2_2 = L0_2
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = L0_2
    L1_3 = L6_1
    L1_3 = L1_3[L2_3]
    if not L1_3 then
      return
    end
    L1_3 = "UPDATE `fishing_simulator_available_contracts` SET progress = NULL WHERE id = @id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.execute
    L3_3 = L1_3
    L4_3 = {}
    L6_3 = L0_2
    L5_3 = L6_1
    L5_3 = L5_3[L6_3]
    L5_3 = L5_3.id
    L4_3["@id"] = L5_3
    L2_3(L3_3, L4_3)
    L2_3 = TriggerClientEvent
    L3_3 = "jon_fishing_simulator:Notify"
    L4_3 = L0_2
    L5_3 = "success"
    L6_3 = Utils
    L6_3 = L6_3.translate
    L7_3 = "contract_cancel"
    L6_3, L7_3 = L6_3(L7_3)
    L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
    L2_3 = TriggerClientEvent
    L3_3 = "jon_fishing_simulator:cancelContract"
    L4_3 = L0_2
    L2_3(L3_3, L4_3)
    L3_3 = L0_2
    L2_3 = L6_1
    L2_3[L3_3] = nil
    L2_3 = openUI
    L3_3 = L0_2
    L4_3 = true
    L2_3(L3_3, L4_3)
  end
  L1_2(L2_2, L3_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:startDive"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:startDive"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L1_3 = "SELECT * FROM `fishing_simulator_available_dives` WHERE id = @id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L5_3 = A1_2.dive_id
    L4_3["@id"] = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    L2_3 = L2_3[1]
    if not L2_3 then
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "dive_invalid"
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
      return
    end
    L3_3 = L2_3.progress
    if nil ~= L3_3 then
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "dive_someone_already_started"
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
      return
    end
    L4_3 = L2_2
    L3_3 = L7_1
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "dive_already_started"
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
      return
    end
    L4_3 = L2_2
    L3_3 = L7_1
    L3_3[L4_3] = L2_3
    L3_3 = "UPDATE `fishing_simulator_available_dives` SET progress = @user_id WHERE id = @id"
    L4_3 = Utils
    L4_3 = L4_3.Database
    L4_3 = L4_3.execute
    L5_3 = L3_3
    L6_3 = {}
    L6_3["@user_id"] = A0_3
    L8_3 = L2_2
    L7_3 = L7_1
    L7_3 = L7_3[L8_3]
    L7_3 = L7_3.id
    L6_3["@id"] = L7_3
    L4_3(L5_3, L6_3)
    L4_3 = TriggerClientEvent
    L5_3 = "jon_fishing_simulator:Notify"
    L6_3 = L2_2
    L7_3 = "success"
    L8_3 = Utils
    L8_3 = L8_3.translate
    L9_3 = "dive_started"
    L8_3, L9_3 = L8_3(L9_3)
    L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
    L4_3 = TriggerClientEvent
    L5_3 = "jon_fishing_simulator:startDive"
    L6_3 = L2_2
    L7_3 = L2_3
    L4_3(L5_3, L6_3, L7_3)
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:finishDive"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:finishDive"
function L16_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = source
  L1_2 = Wrapper
  L2_2 = L0_2
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3
    L2_3 = L0_2
    L1_3 = L7_1
    L1_3 = L1_3[L2_3]
    if not L1_3 then
      return
    end
    L1_3 = GetPlayerPed
    L2_3 = L0_2
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      L2_3 = print
      L3_3 = "^8["
      L4_3 = GetCurrentResourceName
      L4_3 = L4_3()
      L5_3 = "] Source ped from user "
      L6_3 = A0_3
      L7_3 = " ("
      L8_3 = GetPlayerName
      L9_3 = L0_2
      L8_3 = L8_3(L9_3)
      L9_3 = ") not found.^7"
      L3_3 = L3_3 .. L4_3 .. L5_3 .. L6_3 .. L7_3 .. L8_3 .. L9_3
      L2_3(L3_3)
      return
    end
    L2_3 = json
    L2_3 = L2_3.decode
    L4_3 = L0_2
    L3_3 = L7_1
    L3_3 = L3_3[L4_3]
    L3_3 = L3_3.dive_location
    L2_3 = L2_3(L3_3)
    L3_3 = table
    L3_3 = L3_3.unpack
    L4_3 = L2_3
    L3_3, L4_3, L5_3 = L3_3(L4_3)
    L6_3 = GetEntityCoords
    L7_3 = L1_3
    L6_3 = L6_3(L7_3)
    L7_3 = vector3
    L8_3 = L3_3
    L9_3 = L4_3
    L10_3 = L5_3
    L7_3 = L7_3(L8_3, L9_3, L10_3)
    L7_3 = L6_3 - L7_3
    L7_3 = #L7_3
    if L7_3 > 20.0 then
      L8_3 = print
      L9_3 = "^8["
      L10_3 = GetCurrentResourceName
      L10_3 = L10_3()
      L11_3 = "] Money exploit by user: "
      L12_3 = A0_3
      L13_3 = " ("
      L14_3 = GetPlayerName
      L15_3 = L0_2
      L14_3 = L14_3(L15_3)
      L15_3 = ").^7"
      L9_3 = L9_3 .. L10_3 .. L11_3 .. L12_3 .. L13_3 .. L14_3 .. L15_3
      L8_3(L9_3)
      L8_3 = Utils
      L8_3 = L8_3.Webhook
      L8_3 = L8_3.sendWebhookMessage
      L9_3 = WebhookURL
      L10_3 = Utils
      L10_3 = L10_3.translate
      L11_3 = "logs_exploit"
      L10_3 = L10_3(L11_3)
      L11_3 = L10_3
      L10_3 = L10_3.format
      L12_3 = "jon_fishing_simulator:finishDive"
      L13_3 = json
      L13_3 = L13_3.encode
      L14_3 = L6_3
      L13_3 = L13_3(L14_3)
      L14_3 = json
      L14_3 = L14_3.encode
      L16_3 = L0_2
      L15_3 = L7_1
      L15_3 = L15_3[L16_3]
      L14_3 = L14_3(L15_3)
      L15_3 = Utils
      L15_3 = L15_3.Framework
      L15_3 = L15_3.getPlayerIdLog
      L16_3 = L0_2
      L15_3 = L15_3(L16_3)
      L16_3 = os
      L16_3 = L16_3.date
      L17_3 = [[

[]]
      L18_3 = Utils
      L18_3 = L18_3.translate
      L19_3 = "logs_date"
      L18_3 = L18_3(L19_3)
      L19_3 = "]: %d/%m/%Y ["
      L20_3 = Utils
      L20_3 = L20_3.translate
      L21_3 = "logs_hour"
      L20_3 = L20_3(L21_3)
      L21_3 = "]: %H:%M:%S"
      L17_3 = L17_3 .. L18_3 .. L19_3 .. L20_3 .. L21_3
      L16_3 = L16_3(L17_3)
      L15_3 = L15_3 .. L16_3
      L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3 = L10_3(L11_3, L12_3, L13_3, L14_3, L15_3)
      L8_3(L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3)
      return
    end
    L9_3 = L0_2
    L8_3 = L7_1
    L8_3 = L8_3[L9_3]
    L8_3 = L8_3.money_reward
    if L8_3 then
      L8_3 = giveFisherMoney
      L9_3 = A0_3
      L11_3 = L0_2
      L10_3 = L7_1
      L10_3 = L10_3[L11_3]
      L10_3 = L10_3.money_reward
      L11_3 = true
      L8_3(L9_3, L10_3, L11_3)
      L8_3 = TriggerClientEvent
      L9_3 = "jon_fishing_simulator:Notify"
      L10_3 = L0_2
      L11_3 = "success"
      L12_3 = Utils
      L12_3 = L12_3.translate
      L13_3 = "dive_received_money"
      L12_3 = L12_3(L13_3)
      L13_3 = L12_3
      L12_3 = L12_3.format
      L15_3 = L0_2
      L14_3 = L7_1
      L14_3 = L14_3[L15_3]
      L14_3 = L14_3.money_reward
      L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3 = L12_3(L13_3, L14_3)
      L8_3(L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3)
    else
      L8_3 = json
      L8_3 = L8_3.decode
      L10_3 = L0_2
      L9_3 = L7_1
      L9_3 = L9_3[L10_3]
      L9_3 = L9_3.item_reward
      L8_3 = L8_3(L9_3)
      L9_3 = Utils
      L9_3 = L9_3.Framework
      L9_3 = L9_3.givePlayerItem
      L10_3 = L0_2
      L11_3 = L8_3.item
      L12_3 = L8_3.amount
      L9_3 = L9_3(L10_3, L11_3, L12_3)
      if L9_3 then
        L9_3 = TriggerClientEvent
        L10_3 = "jon_fishing_simulator:Notify"
        L11_3 = L0_2
        L12_3 = "success"
        L13_3 = Utils
        L13_3 = L13_3.translate
        L14_3 = "dive_received_item"
        L13_3 = L13_3(L14_3)
        L14_3 = L13_3
        L13_3 = L13_3.format
        L15_3 = L8_3.amount
        L16_3 = L8_3.display_name
        L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3 = L13_3(L14_3, L15_3, L16_3)
        L9_3(L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3)
      else
        L9_3 = TriggerClientEvent
        L10_3 = "jon_fishing_simulator:Notify"
        L11_3 = L0_2
        L12_3 = "error"
        L13_3 = Utils
        L13_3 = L13_3.translate
        L14_3 = "dive_received_item_error"
        L13_3 = L13_3(L14_3)
        L14_3 = L13_3
        L13_3 = L13_3.format
        L15_3 = L8_3.amount
        L16_3 = L8_3.display_name
        L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3 = L13_3(L14_3, L15_3, L16_3)
        L9_3(L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3)
        return
      end
    end
    L8_3 = "UPDATE `fishing_simulator_users` SET total_dives = total_dives + 1 WHERE user_id = @user_id"
    L9_3 = Utils
    L9_3 = L9_3.Database
    L9_3 = L9_3.execute
    L10_3 = L8_3
    L11_3 = {}
    L11_3["@user_id"] = A0_3
    L9_3(L10_3, L11_3)
    L9_3 = "DELETE FROM `fishing_simulator_available_dives` WHERE id = @id"
    L10_3 = Utils
    L10_3 = L10_3.Database
    L10_3 = L10_3.execute
    L11_3 = L9_3
    L12_3 = {}
    L14_3 = L0_2
    L13_3 = L7_1
    L13_3 = L13_3[L14_3]
    L13_3 = L13_3.id
    L12_3["@id"] = L13_3
    L10_3(L11_3, L12_3)
    L11_3 = L0_2
    L10_3 = L7_1
    L10_3[L11_3] = nil
    L10_3 = TriggerClientEvent
    L11_3 = "jon_fishing_simulator:cancelDive"
    L12_3 = L0_2
    L10_3(L11_3, L12_3)
  end
  L1_2(L2_2, L3_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:cancelDive"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:cancelDive"
function L16_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = source
  L1_2 = Wrapper
  L2_2 = L0_2
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = L0_2
    L1_3 = L7_1
    L1_3 = L1_3[L2_3]
    if not L1_3 then
      return
    end
    L1_3 = "UPDATE `fishing_simulator_available_dives` SET progress = NULL WHERE id = @id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.execute
    L3_3 = L1_3
    L4_3 = {}
    L6_3 = L0_2
    L5_3 = L7_1
    L5_3 = L5_3[L6_3]
    L5_3 = L5_3.id
    L4_3["@id"] = L5_3
    L2_3(L3_3, L4_3)
    L2_3 = TriggerClientEvent
    L3_3 = "jon_fishing_simulator:Notify"
    L4_3 = L0_2
    L5_3 = "success"
    L6_3 = Utils
    L6_3 = L6_3.translate
    L7_3 = "dive_cancel"
    L6_3, L7_3 = L6_3(L7_3)
    L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
    L2_3 = TriggerClientEvent
    L3_3 = "jon_fishing_simulator:cancelDive"
    L4_3 = L0_2
    L2_3(L3_3, L4_3)
    L3_3 = L0_2
    L2_3 = L7_1
    L2_3[L3_3] = nil
    L2_3 = openUI
    L3_3 = L0_2
    L4_3 = true
    L2_3(L3_3, L4_3)
  end
  L1_2(L2_2, L3_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:buyUpgrade"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:buyUpgrade"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = "SELECT * FROM `fishing_simulator_users` WHERE user_id = @user_id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L4_3["@user_id"] = A0_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = tonumber
    L4_3 = L2_3[1]
    L5_3 = A1_2.upgrade_type
    L6_3 = "_upgrade"
    L5_3 = L5_3 .. L6_3
    L4_3 = L4_3[L5_3]
    L3_3 = L3_3(L4_3)
    if not L3_3 then
      L3_3 = 0
    end
    L4_3 = L3_3 + 1
    L5_3 = Config
    L5_3 = L5_3.upgrades
    L6_3 = A1_2.upgrade_type
    L5_3 = L5_3[L6_3]
    if not L5_3 then
      L6_3 = print
      L7_3 = "jon_fishing_simulator:buyUpgrade: Invalid upgrade type: "
      L8_3 = A1_2.upgrade_type
      if not L8_3 then
        L8_3 = "undefined"
      end
      L7_3 = L7_3 .. L8_3
      L6_3(L7_3)
      return
    end
    L6_3 = L5_3[L4_3]
    if not L6_3 then
      L6_3 = print
      L7_3 = "jon_fishing_simulator:buyUpgrade: Invalid upgrade level: "
      L8_3 = L4_3 or L8_3
      if not L4_3 then
        L8_3 = "undefined"
      end
      L9_3 = " - "
      L10_3 = A1_2.upgrade_type
      L7_3 = L7_3 .. L8_3 .. L9_3 .. L10_3
      L6_3(L7_3)
      return
    end
    L6_3 = L2_3[1]
    L6_3 = L6_3.skill_points
    L7_3 = L5_3[L4_3]
    L7_3 = L7_3.points_required
    if L6_3 >= L7_3 then
      L6_3 = "UPDATE `fishing_simulator_users` SET "
      L7_3 = A1_2.upgrade_type
      L8_3 = "_upgrade = @level, skill_points = skill_points - @skill_points WHERE user_id = @user_id"
      L6_3 = L6_3 .. L7_3 .. L8_3
      L7_3 = Utils
      L7_3 = L7_3.Database
      L7_3 = L7_3.execute
      L8_3 = L6_3
      L9_3 = {}
      L9_3["@user_id"] = A0_3
      L9_3["@level"] = L4_3
      L10_3 = L5_3[L4_3]
      L10_3 = L10_3.points_required
      L9_3["@skill_points"] = L10_3
      L7_3(L8_3, L9_3)
      L7_3 = TriggerClientEvent
      L8_3 = "jon_fishing_simulator:Notify"
      L9_3 = L2_2
      L10_3 = "success"
      L11_3 = Utils
      L11_3 = L11_3.translate
      L12_3 = "upgrade_purchased"
      L11_3, L12_3 = L11_3(L12_3)
      L7_3(L8_3, L9_3, L10_3, L11_3, L12_3)
      L7_3 = openUI
      L8_3 = L2_2
      L9_3 = true
      L7_3(L8_3, L9_3)
    else
      L6_3 = TriggerClientEvent
      L7_3 = "jon_fishing_simulator:Notify"
      L8_3 = L2_2
      L9_3 = "error"
      L10_3 = Utils
      L10_3 = L10_3.translate
      L11_3 = "insufficient_skill_points"
      L10_3, L11_3, L12_3 = L10_3(L11_3)
      L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:buyEquipment"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:buyEquipment"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L1_3 = Config
    L1_3 = L1_3.equipments_upgrades
    L2_3 = A1_2.equipment_type
    L1_3 = L1_3[L2_3]
    if not L1_3 then
      L2_3 = print
      L3_3 = "jon_fishing_simulator:buyEquipment: Invalid equipment: "
      L4_3 = A1_2.equipment_type
      if not L4_3 then
        L4_3 = "undefined"
      end
      L3_3 = L3_3 .. L4_3
      L2_3(L3_3)
      return
    end
    L2_3 = A1_2.equipment_id
    L2_3 = L1_3[L2_3]
    if not L2_3 then
      L3_3 = print
      L4_3 = "jon_fishing_simulator:buyEquipment: Invalid equipment level: "
      L5_3 = A1_2.equipment_id
      if not L5_3 then
        L5_3 = "undefined"
      end
      L6_3 = " - "
      L7_3 = A1_2.equipment_type
      L4_3 = L4_3 .. L5_3 .. L6_3 .. L7_3
      L3_3(L4_3)
      return
    end
    L3_3 = math
    L3_3 = L3_3.floor
    L4_3 = tonumber
    L5_3 = A1_2.amount
    L4_3 = L4_3(L5_3)
    if not L4_3 then
      L4_3 = 0
    end
    L3_3 = L3_3(L4_3)
    A1_2.amount = L3_3
    L3_3 = A1_2.amount
    if L3_3 then
      L3_3 = A1_2.amount
      if not (L3_3 < 1) then
        goto lbl_57
      end
    end
    L3_3 = TriggerClientEvent
    L4_3 = "jon_fishing_simulator:Notify"
    L5_3 = L2_2
    L6_3 = "error"
    L7_3 = Utils
    L7_3 = L7_3.translate
    L8_3 = "invalid_value"
    L7_3, L8_3, L9_3, L10_3, L11_3 = L7_3(L8_3)
    L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    do return end
    ::lbl_57::
    L3_3 = L2_3.price
    L4_3 = A1_2.amount
    L3_3 = L3_3 * L4_3
    L4_3 = "SELECT money FROM `fishing_simulator_users` WHERE user_id = @user_id"
    L5_3 = Utils
    L5_3 = L5_3.Database
    L5_3 = L5_3.fetchAll
    L6_3 = L4_3
    L7_3 = {}
    L7_3["@user_id"] = A0_3
    L5_3 = L5_3(L6_3, L7_3)
    L5_3 = L5_3[1]
    if L5_3 then
      L6_3 = tonumber
      L7_3 = L5_3.money
      L6_3 = L6_3(L7_3)
      if L3_3 <= L6_3 then
        L6_3 = Utils
        L6_3 = L6_3.Framework
        L6_3 = L6_3.givePlayerItem
        L7_3 = L2_2
        L8_3 = A1_2.equipment_id
        L9_3 = A1_2.amount
        L6_3 = L6_3(L7_3, L8_3, L9_3)
        if L6_3 then
          L6_3 = tryGetFisherMoney
          L7_3 = A0_3
          L8_3 = L3_3
          L9_3 = true
          L6_3(L7_3, L8_3, L9_3)
          L6_3 = TriggerClientEvent
          L7_3 = "jon_fishing_simulator:Notify"
          L8_3 = L2_2
          L9_3 = "success"
          L10_3 = Utils
          L10_3 = L10_3.translate
          L11_3 = "equipment_purchased"
          L10_3, L11_3 = L10_3(L11_3)
          L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
          L6_3 = openUI
          L7_3 = L2_2
          L8_3 = true
          L6_3(L7_3, L8_3)
        else
          L6_3 = TriggerClientEvent
          L7_3 = "jon_fishing_simulator:Notify"
          L8_3 = L2_2
          L9_3 = "error"
          L10_3 = Utils
          L10_3 = L10_3.translate
          L11_3 = "cant_carry_item"
          L10_3, L11_3 = L10_3(L11_3)
          L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
        end
    end
    else
      L6_3 = TriggerClientEvent
      L7_3 = "jon_fishing_simulator:Notify"
      L8_3 = L2_2
      L9_3 = "error"
      L10_3 = Utils
      L10_3 = L10_3.translate
      L11_3 = "insufficient_money"
      L10_3, L11_3 = L10_3(L11_3)
      L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:viewLocation"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:viewLocation"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = "SELECT delivery_location FROM `fishing_simulator_available_contracts` WHERE id = @id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L5_3 = A1_2.contract_id
    L4_3["@id"] = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    L2_3 = L2_3[1]
    if L2_3 then
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:viewLocation"
      L5_3 = L2_2
      L6_3 = json
      L6_3 = L6_3.decode
      L7_3 = L2_3.delivery_location
      L6_3, L7_3, L8_3 = L6_3(L7_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3)
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "success"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "contract_waypoint_set"
      L7_3, L8_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3)
    else
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "contract_invalid"
      L7_3, L8_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:viewPropertyLocation"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:viewPropertyLocation"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = Config
    L1_3 = L1_3.available_items_store
    L1_3 = L1_3.property
    L2_3 = A1_2.property_id
    L1_3 = L1_3[L2_3]
    L1_3 = L1_3.location
    if L1_3 then
      L2_3 = TriggerClientEvent
      L3_3 = "jon_fishing_simulator:viewLocation"
      L4_3 = L2_2
      L5_3 = L1_3
      L2_3(L3_3, L4_3, L5_3)
      L2_3 = TriggerClientEvent
      L3_3 = "jon_fishing_simulator:Notify"
      L4_3 = L2_2
      L5_3 = "success"
      L6_3 = Utils
      L6_3 = L6_3.translate
      L7_3 = "property_waypoint_set"
      L6_3, L7_3 = L6_3(L7_3)
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
    else
      L2_3 = TriggerClientEvent
      L3_3 = "jon_fishing_simulator:Notify"
      L4_3 = L2_2
      L5_3 = "error"
      L6_3 = Utils
      L6_3 = L6_3.translate
      L7_3 = "property_not_found"
      L6_3, L7_3 = L6_3(L7_3)
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:buyVehicle"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:buyVehicle"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    L1_3 = getAmountOfVehicles
    L2_3 = A0_3
    L1_3 = L1_3(L2_3)
    L2_3 = getMaxGarageSlots
    L3_3 = A0_3
    L2_3 = L2_3(L3_3)
    if L1_3 < L2_3 then
      L1_3 = Config
      L1_3 = L1_3.available_items_store
      L2_3 = A1_2.type
      L1_3 = L1_3[L2_3]
      L2_3 = A1_2.vehicle_id
      L1_3 = L1_3[L2_3]
      L1_3 = L1_3.price
      L2_3 = beforeBuyVehicle
      L3_3 = L2_2
      L4_3 = A1_2.type
      L5_3 = A1_2.vehicle_id
      L6_3 = L1_3
      L7_3 = A0_3
      L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
      if L2_3 then
        L2_3 = tryGetFisherMoney
        L3_3 = A0_3
        L4_3 = L1_3
        L5_3 = true
        L2_3 = L2_3(L3_3, L4_3, L5_3)
        if L2_3 then
          L2_3 = "INSERT INTO `fishing_simulator_vehicles` (user_id, vehicle, properties, type) VALUES (@user_id, @vehicle, @properties, @type);"
          L3_3 = Utils
          L3_3 = L3_3.Database
          L3_3 = L3_3.execute
          L4_3 = L2_3
          L5_3 = {}
          L5_3["@user_id"] = A0_3
          L6_3 = A1_2.vehicle_id
          L5_3["@vehicle"] = L6_3
          L6_3 = json
          L6_3 = L6_3.encode
          L7_3 = {}
          L6_3 = L6_3(L7_3)
          L5_3["@properties"] = L6_3
          L6_3 = A1_2.type
          L5_3["@type"] = L6_3
          L3_3(L4_3, L5_3)
          L3_3 = TriggerClientEvent
          L4_3 = "jon_fishing_simulator:Notify"
          L5_3 = L2_2
          L6_3 = "success"
          L7_3 = Utils
          L7_3 = L7_3.translate
          L8_3 = "vehicle_purchased"
          L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3 = L7_3(L8_3)
          L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3)
          L3_3 = Utils
          L3_3 = L3_3.Webhook
          L3_3 = L3_3.sendWebhookMessage
          L4_3 = WebhookURL
          L5_3 = Utils
          L5_3 = L5_3.translate
          L6_3 = "logs_buy_vehicle"
          L5_3 = L5_3(L6_3)
          L6_3 = L5_3
          L5_3 = L5_3.format
          L7_3 = A0_3
          L8_3 = A1_2.vehicle_id
          L9_3 = L1_3
          L10_3 = Utils
          L10_3 = L10_3.Framework
          L10_3 = L10_3.getPlayerIdLog
          L11_3 = L2_2
          L10_3 = L10_3(L11_3)
          L11_3 = os
          L11_3 = L11_3.date
          L12_3 = [[

[]]
          L13_3 = Utils
          L13_3 = L13_3.translate
          L14_3 = "logs_date"
          L13_3 = L13_3(L14_3)
          L14_3 = "]: %d/%m/%Y ["
          L15_3 = Utils
          L15_3 = L15_3.translate
          L16_3 = "logs_hour"
          L15_3 = L15_3(L16_3)
          L16_3 = "]: %H:%M:%S"
          L12_3 = L12_3 .. L13_3 .. L14_3 .. L15_3 .. L16_3
          L11_3 = L11_3(L12_3)
          L10_3 = L10_3 .. L11_3
          L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3 = L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
          L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3)
          L3_3 = openUI
          L4_3 = L2_2
          L5_3 = true
          L3_3(L4_3, L5_3)
        else
          L2_3 = TriggerClientEvent
          L3_3 = "jon_fishing_simulator:Notify"
          L4_3 = L2_2
          L5_3 = "error"
          L6_3 = Utils
          L6_3 = L6_3.translate
          L7_3 = "insufficient_money"
          L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3 = L6_3(L7_3)
          L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3)
        end
      end
    else
      L1_3 = TriggerClientEvent
      L2_3 = "jon_fishing_simulator:Notify"
      L3_3 = L2_2
      L4_3 = "error"
      L5_3 = Utils
      L5_3 = L5_3.translate
      L6_3 = "garage_full"
      L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3 = L5_3(L6_3)
      L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:repairVehicle"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:repairVehicle"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = "SELECT health, vehicle, type FROM `fishing_simulator_vehicles` WHERE user_id = @user_id AND id = @id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L4_3["@user_id"] = A0_3
    L5_3 = A1_2.vehicle_id
    L4_3["@id"] = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L3_3 = L2_3[1]
      if L3_3 then
        L3_3 = L2_3[1]
        L3_3 = L3_3.health
        L4_3 = 900
        if L3_3 < L4_3 then
          L3_3 = L2_3[1]
          L3_3 = L3_3.health
          if L3_3 < 0 then
            L3_3 = L2_3[1]
            L3_3.health = 0
          end
          L3_3 = math
          L3_3 = L3_3.floor
          L4_3 = L2_3[1]
          L4_3 = L4_3.health
          L5_3 = 1000
          L4_3 = L5_3 - L4_3
          L4_3 = L4_3 / 10
          L3_3 = L3_3(L4_3)
          L4_3 = Config
          L4_3 = L4_3.available_items_store
          L5_3 = L2_3[1]
          L5_3 = L5_3.type
          L4_3 = L4_3[L5_3]
          L5_3 = L2_3[1]
          L5_3 = L5_3.vehicle
          L4_3 = L4_3[L5_3]
          if L4_3 then
            L5_3 = L4_3.repair_price
            L5_3 = L5_3 * L3_3
            L6_3 = tryGetFisherMoney
            L7_3 = A0_3
            L8_3 = L5_3
            L9_3 = true
            L6_3 = L6_3(L7_3, L8_3, L9_3)
            if L6_3 then
              L6_3 = "UPDATE `fishing_simulator_vehicles` SET health = 1000 WHERE user_id = @user_id AND id = @id"
              L7_3 = Utils
              L7_3 = L7_3.Database
              L7_3 = L7_3.execute
              L8_3 = L6_3
              L9_3 = {}
              L9_3["@user_id"] = A0_3
              L10_3 = A1_2.vehicle_id
              L9_3["@id"] = L10_3
              L7_3(L8_3, L9_3)
              L7_3 = TriggerClientEvent
              L8_3 = "jon_fishing_simulator:Notify"
              L9_3 = L2_2
              L10_3 = "success"
              L11_3 = Utils
              L11_3 = L11_3.translate
              L12_3 = "vehicle_repaired"
              L11_3, L12_3 = L11_3(L12_3)
              L7_3(L8_3, L9_3, L10_3, L11_3, L12_3)
              L7_3 = openUI
              L8_3 = L2_2
              L9_3 = true
              L7_3(L8_3, L9_3)
            else
              L6_3 = TriggerClientEvent
              L7_3 = "jon_fishing_simulator:Notify"
              L8_3 = L2_2
              L9_3 = "error"
              L10_3 = Utils
              L10_3 = L10_3.translate
              L11_3 = "insufficient_money"
              L10_3, L11_3, L12_3 = L10_3(L11_3)
              L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
            end
          else
            L5_3 = TriggerClientEvent
            L6_3 = "jon_fishing_simulator:Notify"
            L7_3 = L2_2
            L8_3 = "error"
            L9_3 = Utils
            L9_3 = L9_3.translate
            L10_3 = "vehicle_not_found"
            L9_3, L10_3, L11_3, L12_3 = L9_3(L10_3)
            L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
          end
        else
          L3_3 = TriggerClientEvent
          L4_3 = "jon_fishing_simulator:Notify"
          L5_3 = L2_2
          L6_3 = "error"
          L7_3 = Utils
          L7_3 = L7_3.translate
          L8_3 = "vehicle_already_repaired"
          L7_3, L8_3, L9_3, L10_3, L11_3, L12_3 = L7_3(L8_3)
          L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
        end
    end
    else
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "vehicle_not_found"
      L7_3, L8_3, L9_3, L10_3, L11_3, L12_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:refuelVehicle"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:refuelVehicle"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = "SELECT fuel, vehicle, type FROM `fishing_simulator_vehicles` WHERE user_id = @user_id AND id = @id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L4_3["@user_id"] = A0_3
    L5_3 = A1_2.vehicle_id
    L4_3["@id"] = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L3_3 = L2_3[1]
      if L3_3 then
        L3_3 = L2_3[1]
        L3_3 = L3_3.fuel
        if L3_3 < 90 then
          L3_3 = L2_3[1]
          L3_3 = L3_3.fuel
          if L3_3 < 0 then
            L3_3 = L2_3[1]
            L3_3.fuel = 0
          end
          L3_3 = math
          L3_3 = L3_3.floor
          L4_3 = L2_3[1]
          L4_3 = L4_3.fuel
          L5_3 = 100
          L4_3 = L5_3 - L4_3
          L3_3 = L3_3(L4_3)
          L4_3 = Config
          L4_3 = L4_3.available_items_store
          L5_3 = L2_3[1]
          L5_3 = L5_3.type
          L4_3 = L4_3[L5_3]
          L5_3 = L2_3[1]
          L5_3 = L5_3.vehicle
          L4_3 = L4_3[L5_3]
          if L4_3 then
            L5_3 = L4_3.refuel_price
            L5_3 = L5_3 * L3_3
            L6_3 = tryGetFisherMoney
            L7_3 = A0_3
            L8_3 = L5_3
            L9_3 = true
            L6_3 = L6_3(L7_3, L8_3, L9_3)
            if L6_3 then
              L6_3 = "UPDATE `fishing_simulator_vehicles` SET fuel = 100 WHERE user_id = @user_id AND id = @id"
              L7_3 = Utils
              L7_3 = L7_3.Database
              L7_3 = L7_3.execute
              L8_3 = L6_3
              L9_3 = {}
              L9_3["@user_id"] = A0_3
              L10_3 = A1_2.vehicle_id
              L9_3["@id"] = L10_3
              L7_3(L8_3, L9_3)
              L7_3 = TriggerClientEvent
              L8_3 = "jon_fishing_simulator:Notify"
              L9_3 = L2_2
              L10_3 = "success"
              L11_3 = Utils
              L11_3 = L11_3.translate
              L12_3 = "vehicle_refueled"
              L11_3, L12_3 = L11_3(L12_3)
              L7_3(L8_3, L9_3, L10_3, L11_3, L12_3)
              L7_3 = openUI
              L8_3 = L2_2
              L9_3 = true
              L7_3(L8_3, L9_3)
            else
              L6_3 = TriggerClientEvent
              L7_3 = "jon_fishing_simulator:Notify"
              L8_3 = L2_2
              L9_3 = "error"
              L10_3 = Utils
              L10_3 = L10_3.translate
              L11_3 = "insufficient_money"
              L10_3, L11_3, L12_3 = L10_3(L11_3)
              L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
            end
          else
            L5_3 = TriggerClientEvent
            L6_3 = "jon_fishing_simulator:Notify"
            L7_3 = L2_2
            L8_3 = "error"
            L9_3 = Utils
            L9_3 = L9_3.translate
            L10_3 = "vehicle_not_found"
            L9_3, L10_3, L11_3, L12_3 = L9_3(L10_3)
            L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
          end
        else
          L3_3 = TriggerClientEvent
          L4_3 = "jon_fishing_simulator:Notify"
          L5_3 = L2_2
          L6_3 = "error"
          L7_3 = Utils
          L7_3 = L7_3.translate
          L8_3 = "vehicle_already_refueled"
          L7_3, L8_3, L9_3, L10_3, L11_3, L12_3 = L7_3(L8_3)
          L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
        end
    end
    else
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "vehicle_not_found"
      L7_3, L8_3, L9_3, L10_3, L11_3, L12_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:spawnVehicle"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:spawnVehicle"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L1_3 = "SELECT * FROM `fishing_simulator_vehicles` WHERE user_id = @user_id AND id = @id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L4_3["@user_id"] = A0_3
    L5_3 = A1_2.vehicle_id
    L4_3["@id"] = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L3_3 = L2_3[1]
      if L3_3 then
        L4_3 = A1_2.vehicle_id
        L3_3 = L8_1
        L3_3 = L3_3[L4_3]
        if not L3_3 then
          L3_3 = L2_3[1]
          L3_3 = L3_3.health
          L4_3 = 200
          if L3_3 > L4_3 then
            L3_3 = Config
            L3_3 = L3_3.available_items_store
            L4_3 = L2_3[1]
            L4_3 = L4_3.type
            L3_3 = L3_3[L4_3]
            L4_3 = L2_3[1]
            L4_3 = L4_3.vehicle
            L3_3 = L3_3[L4_3]
            if L3_3 then
              L4_3 = L2_3[1]
              L4_3 = L4_3.type
              if "vehicle" == L4_3 then
                L4_3 = TriggerClientEvent
                L5_3 = "jon_fishing_simulator:spawnVehicle"
                L6_3 = L2_2
                L7_3 = L2_3[1]
                L8_3 = Config
                L8_3 = L8_3.fishing_locations
                L9_3 = A0_2
                L8_3 = L8_3[L9_3]
                L8_3 = L8_3.garage_locations
                L9_3 = nil
                L10_3 = Config
                L10_3 = L10_3.vehicle_blips
                L10_3 = L10_3.vehicle
                L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
              else
                L4_3 = TriggerClientEvent
                L5_3 = "jon_fishing_simulator:spawnVehicle"
                L6_3 = L2_2
                L7_3 = L2_3[1]
                L8_3 = Config
                L8_3 = L8_3.fishing_locations
                L9_3 = A0_2
                L8_3 = L8_3[L9_3]
                L8_3 = L8_3.boat_garage_locations
                L9_3 = Config
                L9_3 = L9_3.fishing_locations
                L10_3 = A0_2
                L9_3 = L9_3[L10_3]
                L9_3 = L9_3.boat_teleport_location
                L10_3 = Config
                L10_3 = L10_3.vehicle_blips
                L10_3 = L10_3.boat
                L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
              end
            else
              L4_3 = TriggerClientEvent
              L5_3 = "jon_fishing_simulator:Notify"
              L6_3 = L2_2
              L7_3 = "error"
              L8_3 = Utils
              L8_3 = L8_3.translate
              L9_3 = "vehicle_not_found"
              L8_3, L9_3, L10_3 = L8_3(L9_3)
              L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
            end
          else
            L3_3 = TriggerClientEvent
            L4_3 = "jon_fishing_simulator:Notify"
            L5_3 = L2_2
            L6_3 = "error"
            L7_3 = Utils
            L7_3 = L7_3.translate
            L8_3 = "vehicle_damaged"
            L7_3, L8_3, L9_3, L10_3 = L7_3(L8_3)
            L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
          end
        else
          L3_3 = TriggerClientEvent
          L4_3 = "jon_fishing_simulator:Notify"
          L5_3 = L2_2
          L6_3 = "error"
          L7_3 = Utils
          L7_3 = L7_3.translate
          L8_3 = "vehicle_already_spawned"
          L7_3, L8_3, L9_3, L10_3 = L7_3(L8_3)
          L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
        end
    end
    else
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "vehicle_not_found"
      L7_3, L8_3, L9_3, L10_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:setVehicleSpawned"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:setVehicleSpawned"
function L16_1(A0_2, A1_2)
  local L2_2
  if A1_2 then
    L2_2 = L8_1
    L2_2[A0_2] = nil
  else
    L2_2 = L8_1
    L2_2[A0_2] = true
  end
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:updateVehicleStatus"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:updateVehicleStatus"
function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = source
  L6_2 = A0_2.id
  if L6_2 then
    if A4_2 then
      L6_2 = "UPDATE `fishing_simulator_vehicles` SET traveled_distance = @traveled_distance, health = @health, fuel = @fuel, properties = @properties WHERE id = @id"
      L7_2 = Utils
      L7_2 = L7_2.Database
      L7_2 = L7_2.execute
      L8_2 = L6_2
      L9_2 = {}
      L10_2 = A0_2.traveled_distance
      L9_2["@traveled_distance"] = L10_2
      L10_2 = math
      L10_2 = L10_2.floor
      L11_2 = A1_2 + A2_2
      L11_2 = L11_2 / 2
      L10_2 = L10_2(L11_2)
      L9_2["@health"] = L10_2
      L9_2["@fuel"] = A3_2
      L10_2 = json
      L10_2 = L10_2.encode
      L11_2 = A4_2
      L10_2 = L10_2(L11_2)
      L9_2["@properties"] = L10_2
      L10_2 = A0_2.id
      L9_2["@id"] = L10_2
      L7_2(L8_2, L9_2)
    else
      L6_2 = "UPDATE `fishing_simulator_vehicles` SET traveled_distance = @traveled_distance, health = @health, fuel = @fuel WHERE id = @id"
      L7_2 = Utils
      L7_2 = L7_2.Database
      L7_2 = L7_2.execute
      L8_2 = L6_2
      L9_2 = {}
      L10_2 = A0_2.traveled_distance
      L9_2["@traveled_distance"] = L10_2
      L10_2 = math
      L10_2 = L10_2.floor
      L11_2 = A1_2 + A2_2
      L11_2 = L11_2 / 2
      L10_2 = L10_2(L11_2)
      L9_2["@health"] = L10_2
      L9_2["@fuel"] = A3_2
      L10_2 = A0_2.id
      L9_2["@id"] = L10_2
      L7_2(L8_2, L9_2)
    end
  end
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:sellVehicle"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:sellVehicle"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = "SELECT health, vehicle, type FROM `fishing_simulator_vehicles` WHERE user_id = @user_id AND id = @id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L4_3["@user_id"] = A0_3
    L5_3 = A1_2.vehicle_id
    L4_3["@id"] = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L3_3 = L2_3[1]
      if L3_3 then
        L3_3 = L2_3[1]
        L3_3 = L3_3.health
        L4_3 = 900
        if L3_3 > L4_3 then
          L3_3 = Config
          L3_3 = L3_3.available_items_store
          L4_3 = L2_3[1]
          L4_3 = L4_3.type
          L3_3 = L3_3[L4_3]
          L4_3 = L2_3[1]
          L4_3 = L4_3.vehicle
          L3_3 = L3_3[L4_3]
          if L3_3 then
            L4_3 = Utils
            L4_3 = L4_3.Math
            L4_3 = L4_3.round
            L5_3 = L3_3.price
            L6_3 = Config
            L6_3 = L6_3.vehicle_sell_price_multiplier
            L5_3 = L5_3 * L6_3
            L6_3 = 2
            L4_3 = L4_3(L5_3, L6_3)
            L5_3 = giveFisherMoney
            L6_3 = A0_3
            L7_3 = L4_3
            L5_3(L6_3, L7_3)
            L5_3 = "DELETE FROM `fishing_simulator_vehicles` WHERE user_id = @user_id AND id = @id"
            L6_3 = Utils
            L6_3 = L6_3.Database
            L6_3 = L6_3.execute
            L7_3 = L5_3
            L8_3 = {}
            L8_3["@user_id"] = A0_3
            L9_3 = A1_2.vehicle_id
            L8_3["@id"] = L9_3
            L6_3(L7_3, L8_3)
            L6_3 = TriggerClientEvent
            L7_3 = "jon_fishing_simulator:Notify"
            L8_3 = L2_2
            L9_3 = "success"
            L10_3 = Utils
            L10_3 = L10_3.translate
            L11_3 = "vehicle_sold"
            L10_3 = L10_3(L11_3)
            L11_3 = L10_3
            L10_3 = L10_3.format
            L12_3 = L4_3
            L10_3, L11_3, L12_3 = L10_3(L11_3, L12_3)
            L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
            L6_3 = openUI
            L7_3 = L2_2
            L8_3 = true
            L6_3(L7_3, L8_3)
          else
            L4_3 = TriggerClientEvent
            L5_3 = "jon_fishing_simulator:Notify"
            L6_3 = L2_2
            L7_3 = "error"
            L8_3 = Utils
            L8_3 = L8_3.translate
            L9_3 = "vehicle_not_found"
            L8_3, L9_3, L10_3, L11_3, L12_3 = L8_3(L9_3)
            L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
          end
        else
          L3_3 = TriggerClientEvent
          L4_3 = "jon_fishing_simulator:Notify"
          L5_3 = L2_2
          L6_3 = "error"
          L7_3 = Utils
          L7_3 = L7_3.translate
          L8_3 = "vehicle_damaged"
          L7_3, L8_3, L9_3, L10_3, L11_3, L12_3 = L7_3(L8_3)
          L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
        end
    end
    else
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "vehicle_not_found"
      L7_3, L8_3, L9_3, L10_3, L11_3, L12_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:buyProperty"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:buyProperty"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    L1_3 = Config
    L1_3 = L1_3.available_items_store
    L2_3 = A1_2.type
    L1_3 = L1_3[L2_3]
    L2_3 = A1_2.property_id
    L1_3 = L1_3[L2_3]
    L1_3 = L1_3.price
    L2_3 = beforeBuyProperty
    L3_3 = L2_2
    L4_3 = A1_2.property_id
    L5_3 = L1_3
    L6_3 = A0_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if L2_3 then
      L2_3 = tryGetFisherMoney
      L3_3 = A0_3
      L4_3 = L1_3
      L5_3 = true
      L2_3 = L2_3(L3_3, L4_3, L5_3)
      if L2_3 then
        L2_3 = "INSERT INTO `fishing_simulator_properties` (user_id, property, stock) VALUES (@user_id, @property, @stock);"
        L3_3 = Utils
        L3_3 = L3_3.Database
        L3_3 = L3_3.execute
        L4_3 = L2_3
        L5_3 = {}
        L5_3["@user_id"] = A0_3
        L6_3 = A1_2.property_id
        L5_3["@property"] = L6_3
        L6_3 = json
        L6_3 = L6_3.encode
        L7_3 = {}
        L6_3 = L6_3(L7_3)
        L5_3["@stock"] = L6_3
        L3_3(L4_3, L5_3)
        L3_3 = TriggerClientEvent
        L4_3 = "jon_fishing_simulator:Notify"
        L5_3 = L2_2
        L6_3 = "success"
        L7_3 = Utils
        L7_3 = L7_3.translate
        L8_3 = "property_purchased"
        L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3 = L7_3(L8_3)
        L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3)
        L3_3 = Utils
        L3_3 = L3_3.Webhook
        L3_3 = L3_3.sendWebhookMessage
        L4_3 = WebhookURL
        L5_3 = Utils
        L5_3 = L5_3.translate
        L6_3 = "logs_buy_property"
        L5_3 = L5_3(L6_3)
        L6_3 = L5_3
        L5_3 = L5_3.format
        L7_3 = A0_3
        L8_3 = A1_2.property_id
        L9_3 = L1_3
        L10_3 = Utils
        L10_3 = L10_3.Framework
        L10_3 = L10_3.getPlayerIdLog
        L11_3 = L2_2
        L10_3 = L10_3(L11_3)
        L11_3 = os
        L11_3 = L11_3.date
        L12_3 = [[

[]]
        L13_3 = Utils
        L13_3 = L13_3.translate
        L14_3 = "logs_date"
        L13_3 = L13_3(L14_3)
        L14_3 = "]: %d/%m/%Y ["
        L15_3 = Utils
        L15_3 = L15_3.translate
        L16_3 = "logs_hour"
        L15_3 = L15_3(L16_3)
        L16_3 = "]: %H:%M:%S"
        L12_3 = L12_3 .. L13_3 .. L14_3 .. L15_3 .. L16_3
        L11_3 = L11_3(L12_3)
        L10_3 = L10_3 .. L11_3
        L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3 = L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
        L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3)
        L3_3 = openUI
        L4_3 = L2_2
        L5_3 = true
        L3_3(L4_3, L5_3)
      else
        L2_3 = TriggerClientEvent
        L3_3 = "jon_fishing_simulator:Notify"
        L4_3 = L2_2
        L5_3 = "error"
        L6_3 = Utils
        L6_3 = L6_3.translate
        L7_3 = "insufficient_money"
        L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3 = L6_3(L7_3)
        L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3)
      end
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:repairProperty"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:repairProperty"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = "SELECT property_condition, property FROM `fishing_simulator_properties` WHERE user_id = @user_id AND id = @id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L4_3["@user_id"] = A0_3
    L5_3 = A1_2.property_id
    L4_3["@id"] = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L3_3 = L2_3[1]
      if L3_3 then
        L3_3 = L2_3[1]
        L3_3 = L3_3.property_condition
        L4_3 = 900
        if L3_3 < L4_3 then
          L3_3 = L2_3[1]
          L3_3 = L3_3.property_condition
          if L3_3 < 0 then
            L3_3 = L2_3[1]
            L3_3.property_condition = 0
          end
          L3_3 = L2_3[1]
          L3_3 = L3_3.property_condition
          L4_3 = 100
          L3_3 = L4_3 - L3_3
          L4_3 = Config
          L4_3 = L4_3.available_items_store
          L4_3 = L4_3.property
          L5_3 = L2_3[1]
          L5_3 = L5_3.property
          L4_3 = L4_3[L5_3]
          if L4_3 then
            L5_3 = L4_3.repair_price
            L5_3 = L5_3 * L3_3
            L6_3 = tryGetFisherMoney
            L7_3 = A0_3
            L8_3 = L5_3
            L9_3 = true
            L6_3 = L6_3(L7_3, L8_3, L9_3)
            if L6_3 then
              L6_3 = "UPDATE `fishing_simulator_properties` SET property_condition = 100 WHERE user_id = @user_id AND id = @id"
              L7_3 = Utils
              L7_3 = L7_3.Database
              L7_3 = L7_3.execute
              L8_3 = L6_3
              L9_3 = {}
              L9_3["@user_id"] = A0_3
              L10_3 = A1_2.property_id
              L9_3["@id"] = L10_3
              L7_3(L8_3, L9_3)
              L7_3 = TriggerClientEvent
              L8_3 = "jon_fishing_simulator:Notify"
              L9_3 = L2_2
              L10_3 = "success"
              L11_3 = Utils
              L11_3 = L11_3.translate
              L12_3 = "property_repaired"
              L11_3, L12_3 = L11_3(L12_3)
              L7_3(L8_3, L9_3, L10_3, L11_3, L12_3)
              L7_3 = openUI
              L8_3 = L2_2
              L9_3 = true
              L7_3(L8_3, L9_3)
            else
              L6_3 = TriggerClientEvent
              L7_3 = "jon_fishing_simulator:Notify"
              L8_3 = L2_2
              L9_3 = "error"
              L10_3 = Utils
              L10_3 = L10_3.translate
              L11_3 = "insufficient_money"
              L10_3, L11_3, L12_3 = L10_3(L11_3)
              L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
            end
          else
            L5_3 = TriggerClientEvent
            L6_3 = "jon_fishing_simulator:Notify"
            L7_3 = L2_2
            L8_3 = "error"
            L9_3 = Utils
            L9_3 = L9_3.translate
            L10_3 = "property_not_found"
            L9_3, L10_3, L11_3, L12_3 = L9_3(L10_3)
            L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
          end
        else
          L3_3 = TriggerClientEvent
          L4_3 = "jon_fishing_simulator:Notify"
          L5_3 = L2_2
          L6_3 = "error"
          L7_3 = Utils
          L7_3 = L7_3.translate
          L8_3 = "property_already_repaired"
          L7_3, L8_3, L9_3, L10_3, L11_3, L12_3 = L7_3(L8_3)
          L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
        end
    end
    else
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "property_not_found"
      L7_3, L8_3, L9_3, L10_3, L11_3, L12_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:sellProperty"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:sellProperty"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = "SELECT property FROM `fishing_simulator_properties` WHERE user_id = @user_id AND id = @id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L4_3["@user_id"] = A0_3
    L5_3 = A1_2.property_id
    L4_3["@id"] = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L3_3 = L2_3[1]
      if L3_3 then
        L3_3 = Config
        L3_3 = L3_3.available_items_store
        L3_3 = L3_3.property
        L4_3 = L2_3[1]
        L4_3 = L4_3.property
        L3_3 = L3_3[L4_3]
        if L3_3 then
          L4_3 = Utils
          L4_3 = L4_3.Math
          L4_3 = L4_3.round
          L5_3 = L3_3.price
          L6_3 = Config
          L6_3 = L6_3.property_sell_price_multiplier
          L5_3 = L5_3 * L6_3
          L6_3 = 2
          L4_3 = L4_3(L5_3, L6_3)
          L5_3 = giveFisherMoney
          L6_3 = A0_3
          L7_3 = L4_3
          L5_3(L6_3, L7_3)
          L5_3 = "DELETE FROM `fishing_simulator_properties` WHERE id = @id;"
          L6_3 = Utils
          L6_3 = L6_3.Database
          L6_3 = L6_3.execute
          L7_3 = L5_3
          L8_3 = {}
          L9_3 = A1_2.property_id
          L8_3["@id"] = L9_3
          L6_3(L7_3, L8_3)
          L6_3 = TriggerClientEvent
          L7_3 = "jon_fishing_simulator:Notify"
          L8_3 = L2_2
          L9_3 = "success"
          L10_3 = Utils
          L10_3 = L10_3.translate
          L11_3 = "property_sold"
          L10_3 = L10_3(L11_3)
          L11_3 = L10_3
          L10_3 = L10_3.format
          L12_3 = L4_3
          L10_3, L11_3, L12_3 = L10_3(L11_3, L12_3)
          L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
          L6_3 = openUI
          L7_3 = L2_2
          L8_3 = true
          L6_3(L7_3, L8_3)
        end
    end
    else
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "property_not_found"
      L7_3, L8_3, L9_3, L10_3, L11_3, L12_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:withdrawMoney"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:withdrawMoney"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L1_3 = "SELECT * FROM `fishing_simulator_loans` WHERE user_id = @user_id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L4_3["@user_id"] = A0_3
    L2_3 = L2_3(L3_3, L4_3)
    L2_3 = L2_3[1]
    -- If player has a loan with remaining amount, block withdrawal immediately
    if L2_3 and L2_3.remaining_amount and L2_3.remaining_amount > 0 then
      TriggerClientEvent("jon_fishing_simulator:Notify", L2_2, "error", Utils.translate("pay_loans"))
      return
    end
    L3_3 = Utils
    L3_3 = L3_3.Math
    L3_3 = L3_3.round
    L4_3 = tonumber
    L5_3 = A1_2.amount
    L4_3 = L4_3(L5_3)
    if not L4_3 then
      L4_3 = 0
    end
    L5_3 = 2
    L3_3 = L3_3(L4_3, L5_3)
  if L3_3 and L3_3 > 0 then
      L4_3 = tryGetFisherMoney
      L5_3 = A0_3
      L6_3 = L3_3
      L7_3 = false
      L4_3 = L4_3(L5_3, L6_3, L7_3)
      if L4_3 then
        L4_3 = beforeWithdrawMoney
        L5_3 = L2_2
        L6_3 = L3_3
        L7_3 = getAccount
        L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3 = L7_3()
        L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
        if L4_3 then
          L4_3 = Utils
          L4_3 = L4_3.Framework
          L4_3 = L4_3.giveAccountMoney
          L5_3 = L2_2
          L6_3 = L3_3
          L7_3 = getAccount
          L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3 = L7_3()
          L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
          L4_3 = TriggerClientEvent
          L5_3 = "jon_fishing_simulator:Notify"
          L6_3 = L2_2
          L7_3 = "success"
          L8_3 = Utils
          L8_3 = L8_3.translate
          L9_3 = "money_withdrawn"
          L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3 = L8_3(L9_3)
          L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
          L4_3 = Utils
          L4_3 = L4_3.Webhook
          L4_3 = L4_3.sendWebhookMessage
          L5_3 = WebhookURL
          L6_3 = Utils
          L6_3 = L6_3.translate
          L7_3 = "logs_withdraw"
          L6_3 = L6_3(L7_3)
          L7_3 = L6_3
          L6_3 = L6_3.format
          L8_3 = L3_3
          L9_3 = Utils
          L9_3 = L9_3.Framework
          L9_3 = L9_3.getPlayerIdLog
          L10_3 = L2_2
          L9_3 = L9_3(L10_3)
          L10_3 = os
          L10_3 = L10_3.date
          L11_3 = [[

[]]
          L12_3 = Utils
          L12_3 = L12_3.translate
          L13_3 = "logs_date"
          L12_3 = L12_3(L13_3)
          L13_3 = "]: %d/%m/%Y ["
          L14_3 = Utils
          L14_3 = L14_3.translate
          L15_3 = "logs_hour"
          L14_3 = L14_3(L15_3)
          L15_3 = "]: %H:%M:%S"
          L11_3 = L11_3 .. L12_3 .. L13_3 .. L14_3 .. L15_3
          L10_3 = L10_3(L11_3)
          L9_3 = L9_3 .. L10_3
          L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3 = L6_3(L7_3, L8_3, L9_3)
          L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
          L4_3 = openUI
          L5_3 = L2_2
          L6_3 = true
          L4_3(L5_3, L6_3)
        end
    end
    else
      local L_errTr = Utils.translate("insufficient_money")
      TriggerClientEvent("jon_fishing_simulator:Notify", L2_2, "error", L_errTr)
      return
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:depositMoney"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:depositMoney"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L1_3 = Utils
    L1_3 = L1_3.Math
    L1_3 = L1_3.round
    L2_3 = tonumber
    L3_3 = A1_2.amount
    L2_3 = L2_3(L3_3)
    if not L2_3 then
      L2_3 = 0
    end
    L3_3 = 2
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 and L1_3 > 0 then
      L2_3 = beforeDepositMoney
      L3_3 = L2_2
      L4_3 = L1_3
      L5_3 = getAccount
      L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L5_3()
      L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
      if L2_3 then
        L2_3 = Utils
        L2_3 = L2_3.Framework
        L2_3 = L2_3.tryRemoveAccountMoney
        L3_3 = L2_2
        L4_3 = L1_3
        L5_3 = getAccount
        L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L5_3()
        L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
        if L2_3 then
          L2_3 = giveFisherMoney
          L3_3 = A0_3
          L4_3 = L1_3
          L2_3(L3_3, L4_3)
          L2_3 = TriggerClientEvent
          L3_3 = "jon_fishing_simulator:Notify"
          L4_3 = L2_2
          L5_3 = "success"
          L6_3 = Utils
          L6_3 = L6_3.translate
          L7_3 = "money_deposited"
          L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L6_3(L7_3)
          L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
          L2_3 = Utils
          L2_3 = L2_3.Webhook
          L2_3 = L2_3.sendWebhookMessage
          L3_3 = WebhookURL
          L4_3 = Utils
          L4_3 = L4_3.translate
          L5_3 = "logs_deposit"
          L4_3 = L4_3(L5_3)
          L5_3 = L4_3
          L4_3 = L4_3.format
          L6_3 = L1_3
          L7_3 = Utils
          L7_3 = L7_3.Framework
          L7_3 = L7_3.getPlayerIdLog
          L8_3 = L2_2
          L7_3 = L7_3(L8_3)
          L8_3 = os
          L8_3 = L8_3.date
          L9_3 = [[

[]]
          L10_3 = Utils
          L10_3 = L10_3.translate
          L11_3 = "logs_date"
          L10_3 = L10_3(L11_3)
          L11_3 = "]: %d/%m/%Y ["
          L12_3 = Utils
          L12_3 = L12_3.translate
          L13_3 = "logs_hour"
          L12_3 = L12_3(L13_3)
          L13_3 = "]: %H:%M:%S"
          L9_3 = L9_3 .. L10_3 .. L11_3 .. L12_3 .. L13_3
          L8_3 = L8_3(L9_3)
          L7_3 = L7_3 .. L8_3
          L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L4_3(L5_3, L6_3, L7_3)
          L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
          L2_3 = openUI
          L3_3 = L2_2
          L4_3 = true
          L2_3(L3_3, L4_3)
        else
          L2_3 = TriggerClientEvent
          L3_3 = "jon_fishing_simulator:Notify"
          L4_3 = L2_2
          L5_3 = "error"
          L6_3 = Utils
          L6_3 = L6_3.translate
          L7_3 = "insufficient_money"
          L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L6_3(L7_3)
          L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
        end
      end
    else
      L2_3 = TriggerClientEvent
      L3_3 = "jon_fishing_simulator:Notify"
      L4_3 = L2_2
      L5_3 = "error"
      L6_3 = Utils
      L6_3 = L6_3.translate
      L7_3 = "invalid_value"
      L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L6_3(L7_3)
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:loan"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:loan"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = Config
    L1_3 = L1_3.disable_loans
    if L1_3 then
      return
    end
    L1_3 = Config
    L1_3 = L1_3.loans
    L1_3 = L1_3.plans
    L2_3 = A1_2.loan_id
    L2_3 = L2_3 + 1
    L1_3 = L1_3[L2_3]
    L2_3 = "SELECT * FROM `fishing_simulator_loans` WHERE user_id = @user_id"
    L3_3 = Utils
    L3_3 = L3_3.Database
    L3_3 = L3_3.fetchAll
    L4_3 = L2_3
    L5_3 = {}
    L5_3["@user_id"] = A0_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = 0
    L5_3 = pairs
    L6_3 = L3_3
    L5_3, L6_3, L7_3, L8_3 = L5_3(L6_3)
    for L9_3, L10_3 in L5_3, L6_3, L7_3, L8_3 do
      L11_3 = tonumber
      L12_3 = L10_3.loan
      L11_3 = L11_3(L12_3)
      L4_3 = L4_3 + L11_3
    end
    L5_3 = tonumber
    L6_3 = A1_2.loan_id
    L5_3 = L5_3(L6_3)
    if not L5_3 then
      L5_3 = 0
    end
    A1_2.loan_id = L5_3
    L5_3 = L1_3.loan_amount
    L5_3 = L4_3 + L5_3
    L6_3 = getMaxLoan
    L7_3 = A0_3
    L6_3 = L6_3(L7_3)
    if L5_3 <= L6_3 then
      L5_3 = "INSERT INTO `fishing_simulator_loans` (user_id,loan,remaining_amount,day_cost,taxes_on_day,timer) VALUES (@user_id,@loan,@remaining_amount,@day_cost,@taxes_on_day,@timer);"
      L6_3 = Utils
      L6_3 = L6_3.Database
      L6_3 = L6_3.execute
      L7_3 = L5_3
      L8_3 = {}
      L8_3["@user_id"] = A0_3
      L9_3 = L1_3.loan_amount
      L8_3["@loan"] = L9_3
      L9_3 = L1_3.loan_amount
      L8_3["@remaining_amount"] = L9_3
      L9_3 = calculateDailyPayment
      L10_3 = L1_3
      L9_3 = L9_3(L10_3)
      L8_3["@day_cost"] = L9_3
      L9_3 = math
      L9_3 = L9_3.ceil
      L10_3 = L1_3.loan_amount
      L11_3 = L1_3.repayment_days
      L10_3 = L10_3 / L11_3
      L9_3 = L9_3(L10_3)
      L8_3["@taxes_on_day"] = L9_3
      L9_3 = os
      L9_3 = L9_3.time
      L9_3 = L9_3()
      L8_3["@timer"] = L9_3
      L6_3(L7_3, L8_3)
      L6_3 = giveFisherMoney
      L7_3 = A0_3
      L8_3 = L1_3.loan_amount
      L6_3(L7_3, L8_3)
      L6_3 = TriggerClientEvent
      L7_3 = "jon_fishing_simulator:Notify"
      L8_3 = L2_2
      L9_3 = "success"
      L10_3 = Utils
      L10_3 = L10_3.translate
      L11_3 = "loan"
      L10_3, L11_3, L12_3 = L10_3(L11_3)
      L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
      L6_3 = openUI
      L7_3 = L2_2
      L8_3 = true
      L6_3(L7_3, L8_3)
    else
      L5_3 = TriggerClientEvent
      L6_3 = "jon_fishing_simulator:Notify"
      L7_3 = L2_2
      L8_3 = "error"
      L9_3 = Utils
      L9_3 = L9_3.translate
      L10_3 = "no_loan"
      L9_3, L10_3, L11_3, L12_3 = L9_3(L10_3)
      L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.loan_amount
  L2_2 = A0_2.interest_rate
  L2_2 = L2_2 / 100
  L1_2 = L1_2 * L2_2
  L2_2 = A0_2.loan_amount
  L2_2 = L2_2 + L1_2
  L3_2 = A0_2.repayment_days
  L3_2 = L2_2 / L3_2
  return L3_2
end
calculateDailyPayment = L14_1
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:payLoan"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:payLoan"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L1_3 = "SELECT * FROM `fishing_simulator_loans` WHERE id = @id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L5_3 = A1_2.loan_id
    L4_3["@id"] = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    L2_3 = L2_3[1]
    if not L2_3 then
      return
    end
    L3_3 = tryGetFisherMoney
    L4_3 = A0_3
    L5_3 = L2_3.remaining_amount
    L3_3 = L3_3(L4_3, L5_3)
    if L3_3 then
      L3_3 = "DELETE FROM `fishing_simulator_loans` WHERE id = @id;"
      L4_3 = Utils
      L4_3 = L4_3.Database
      L4_3 = L4_3.execute
      L5_3 = L3_3
      L6_3 = {}
      L7_3 = A1_2.loan_id
      L6_3["@id"] = L7_3
      L4_3(L5_3, L6_3)
      L4_3 = TriggerClientEvent
      L5_3 = "jon_fishing_simulator:Notify"
      L6_3 = L2_2
      L7_3 = "success"
      L8_3 = Utils
      L8_3 = L8_3.translate
      L9_3 = "loan_paid"
      L8_3, L9_3 = L8_3(L9_3)
      L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
      L4_3 = openUI
      L5_3 = L2_2
      L6_3 = true
      L4_3(L5_3, L6_3)
    else
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "insufficient_money"
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:withdrawItem"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:withdrawItem"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L1_3 = "SELECT stock FROM `fishing_simulator_properties` WHERE property = @property and user_id = @user_id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L5_3 = A1_2.property
    L4_3["@property"] = L5_3
    L4_3["@user_id"] = A0_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L3_3 = L2_3[1]
      if L3_3 then
        L3_3 = Config
        L3_3 = L3_3.fishes_available
        L4_3 = A1_2.item
        L3_3 = L3_3[L4_3]
        if L3_3 then
          L4_3 = math
          L4_3 = L4_3.floor
          L5_3 = tonumber
          L6_3 = A1_2.amount
          L5_3 = L5_3(L6_3)
          if not L5_3 then
            L5_3 = 0
          end
          L4_3 = L4_3(L5_3)
          A1_2.amount = L4_3
          L4_3 = json
          L4_3 = L4_3.decode
          L5_3 = L2_3[1]
          L5_3 = L5_3.stock
          L4_3 = L4_3(L5_3)
          L5_3 = A1_2.amount
          if L5_3 > 0 then
            L5_3 = A1_2.item
            L5_3 = L4_3[L5_3]
            if L5_3 then
              L5_3 = A1_2.item
              L5_3 = L4_3[L5_3]
              L6_3 = A1_2.amount
              L5_3 = L5_3 - L6_3
              if L5_3 >= 0 then
                L5_3 = Utils
                L5_3 = L5_3.Framework
                L5_3 = L5_3.givePlayerItem
                L6_3 = L2_2
                L7_3 = A1_2.item
                L8_3 = A1_2.amount
                L5_3 = L5_3(L6_3, L7_3, L8_3)
                if L5_3 then
                  L5_3 = A1_2.item
                  L6_3 = A1_2.item
                  L6_3 = L4_3[L6_3]
                  L7_3 = A1_2.amount
                  L6_3 = L6_3 - L7_3
                  L4_3[L5_3] = L6_3
                  L5_3 = A1_2.item
                  L5_3 = L4_3[L5_3]
                  if 0 == L5_3 then
                    L5_3 = A1_2.item
                    L4_3[L5_3] = nil
                  end
                  L5_3 = "UPDATE `fishing_simulator_properties` SET stock = @stock WHERE property = @property and user_id = @user_id"
                  L6_3 = Utils
                  L6_3 = L6_3.Database
                  L6_3 = L6_3.execute
                  L7_3 = L5_3
                  L8_3 = {}
                  L9_3 = json
                  L9_3 = L9_3.encode
                  L10_3 = L4_3
                  L9_3 = L9_3(L10_3)
                  L8_3["@stock"] = L9_3
                  L9_3 = A1_2.property
                  L8_3["@property"] = L9_3
                  L8_3["@user_id"] = A0_3
                  L6_3(L7_3, L8_3)
                  L6_3 = TriggerClientEvent
                  L7_3 = "jon_fishing_simulator:Notify"
                  L8_3 = L2_2
                  L9_3 = "success"
                  L10_3 = Utils
                  L10_3 = L10_3.translate
                  L11_3 = "stock_item_withdrawn"
                  L10_3, L11_3 = L10_3(L11_3)
                  L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
                  L6_3 = openPropertyUI
                  L7_3 = L2_2
                  L8_3 = A1_2.property
                  L6_3(L7_3, L8_3)
                else
                  L5_3 = TriggerClientEvent
                  L6_3 = "jon_fishing_simulator:Notify"
                  L7_3 = L2_2
                  L8_3 = "error"
                  L9_3 = Utils
                  L9_3 = L9_3.translate
                  L10_3 = "cant_carry_item"
                  L9_3, L10_3, L11_3 = L9_3(L10_3)
                  L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
                end
            end
          end
          else
            L5_3 = TriggerClientEvent
            L6_3 = "jon_fishing_simulator:Notify"
            L7_3 = L2_2
            L8_3 = "error"
            L9_3 = Utils
            L9_3 = L9_3.translate
            L10_3 = "invalid_value"
            L9_3, L10_3, L11_3 = L9_3(L10_3)
            L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
          end
        else
          L4_3 = TriggerClientEvent
          L5_3 = "jon_fishing_simulator:Notify"
          L6_3 = L2_2
          L7_3 = "error"
          L8_3 = Utils
          L8_3 = L8_3.translate
          L9_3 = "stock_cannot_withdraw"
          L8_3, L9_3, L10_3, L11_3 = L8_3(L9_3)
          L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
        end
      end
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:depositItem"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:depositItem"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
    L1_3 = "SELECT stock FROM `fishing_simulator_properties` WHERE property = @property and user_id = @user_id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L5_3 = A1_2.property
    L4_3["@property"] = L5_3
    L4_3["@user_id"] = A0_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L3_3 = L2_3[1]
      if L3_3 then
        L3_3 = math
        L3_3 = L3_3.floor
        L4_3 = tonumber
        L5_3 = A1_2.amount
        L4_3 = L4_3(L5_3)
        if not L4_3 then
          L4_3 = 0
        end
        L3_3 = L3_3(L4_3)
        A1_2.amount = L3_3
        L3_3 = json
        L3_3 = L3_3.decode
        L4_3 = L2_3[1]
        L4_3 = L4_3.stock
        L3_3 = L3_3(L4_3)
        L4_3 = A1_2.amount
        if L4_3 > 0 then
          L4_3 = getStockWeight
          L5_3 = L3_3
          L4_3 = L4_3(L5_3)
          L5_3 = getMaxStock
          L6_3 = A1_2.property
          L5_3 = L5_3(L6_3)
          L6_3 = Config
          L6_3 = L6_3.fishes_available
          L7_3 = A1_2.item
          L6_3 = L6_3[L7_3]
          if L6_3 then
            L7_3 = A1_2.amount
            L8_3 = L6_3.weight
            L7_3 = L7_3 * L8_3
            L7_3 = L4_3 + L7_3
            if L5_3 >= L7_3 then
              L7_3 = Utils
              L7_3 = L7_3.Framework
              L7_3 = L7_3.getPlayerItem
              L8_3 = L2_2
              L9_3 = A1_2.item
              L10_3 = A1_2.amount
              L7_3 = L7_3(L8_3, L9_3, L10_3)
              if L7_3 then
                if not L3_3 then
                  L7_3 = {}
                  L3_3 = L7_3
                end
                L7_3 = A1_2.item
                L7_3 = L3_3[L7_3]
                if not L7_3 then
                  L7_3 = A1_2.item
                  L3_3[L7_3] = 0
                end
                L7_3 = A1_2.item
                L8_3 = A1_2.item
                L8_3 = L3_3[L8_3]
                L9_3 = A1_2.amount
                L8_3 = L8_3 + L9_3
                L3_3[L7_3] = L8_3
                L7_3 = "UPDATE `fishing_simulator_properties` SET stock = @stock , property = @property , user_id = @user_id WHERE property = @property and user_id = @user_id"
                L8_3 = Utils
                L8_3 = L8_3.Database
                L8_3 = L8_3.execute
                L9_3 = L7_3
                L10_3 = {}
                L11_3 = A1_2.property
                L10_3["@property"] = L11_3
                L10_3["@user_id"] = A0_3
                L11_3 = json
                L11_3 = L11_3.encode
                L12_3 = L3_3
                L11_3 = L11_3(L12_3)
                L10_3["@stock"] = L11_3
                L8_3(L9_3, L10_3)
                L8_3 = TriggerClientEvent
                L9_3 = "jon_fishing_simulator:Notify"
                L10_3 = L2_2
                L11_3 = "success"
                L12_3 = Utils
                L12_3 = L12_3.translate
                L13_3 = "stock_item_deposited"
                L12_3, L13_3, L14_3 = L12_3(L13_3)
                L8_3(L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
                L8_3 = openPropertyUI
                L9_3 = L2_2
                L10_3 = A1_2.property
                L8_3(L9_3, L10_3)
              else
                L7_3 = TriggerClientEvent
                L8_3 = "jon_fishing_simulator:Notify"
                L9_3 = L2_2
                L10_3 = "error"
                L11_3 = Utils
                L11_3 = L11_3.translate
                L12_3 = "dont_have_item"
                L11_3 = L11_3(L12_3)
                L12_3 = L11_3
                L11_3 = L11_3.format
                L13_3 = A1_2.amount
                L14_3 = L6_3.name
                L11_3, L12_3, L13_3, L14_3 = L11_3(L12_3, L13_3, L14_3)
                L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
              end
            else
              L7_3 = TriggerClientEvent
              L8_3 = "jon_fishing_simulator:Notify"
              L9_3 = L2_2
              L10_3 = "error"
              L11_3 = Utils
              L11_3 = L11_3.translate
              L12_3 = "stock_property_full"
              L11_3, L12_3, L13_3, L14_3 = L11_3(L12_3)
              L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
            end
          end
        else
          L4_3 = TriggerClientEvent
          L5_3 = "jon_fishing_simulator:Notify"
          L6_3 = L2_2
          L7_3 = "error"
          L8_3 = Utils
          L8_3 = L8_3.translate
          L9_3 = "invalid_value"
          L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3 = L8_3(L9_3)
          L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
        end
      end
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:sellFish"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:sellFish"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3
    L1_3 = math
    L1_3 = L1_3.floor
    L2_3 = tonumber
    L3_3 = A1_2.amount
    L2_3 = L2_3(L3_3)
    if not L2_3 then
      L2_3 = 0
    end
    L1_3 = L1_3(L2_3)
    if L1_3 <= 0 then
      L2_3 = TriggerClientEvent
      L3_3 = "jon_fishing_simulator:Notify"
      L4_3 = L2_2
      L5_3 = "error"
      L6_3 = Utils
      L6_3 = L6_3.translate
      L7_3 = "invalid_value"
      L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3 = L6_3(L7_3)
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3)
      return
    end
    L2_3 = Config
    L2_3 = L2_3.fish_stores
    L3_3 = A0_2
    L2_3 = L2_3[L3_3]
    if not L2_3 then
      return
    end
    L3_3 = Config
    L3_3 = L3_3.fishes_available
    L4_3 = A1_2.fish_id
    L3_3 = L3_3[L4_3]
    if not L3_3 then
      L4_3 = A1_2.area
      if "others" == L4_3 then
        L4_3 = L2_3.items_to_sell
        L5_3 = A1_2.fish_id
        L3_3 = L4_3[L5_3]
        if not L3_3 then
          return
        end
      end
    end
    L4_3 = GetPlayerPed
    L5_3 = L2_2
    L4_3 = L4_3(L5_3)
    if not L4_3 then
      return
    end
    L5_3 = GetEntityCoords
    L6_3 = L4_3
    L5_3 = L5_3(L6_3)
    L6_3 = vector3
    L7_3 = L2_3.menu_location
    L7_3 = L7_3[1]
    L8_3 = L2_3.menu_location
    L8_3 = L8_3[2]
    L9_3 = L2_3.menu_location
    L9_3 = L9_3[3]
    L6_3 = L6_3(L7_3, L8_3, L9_3)
    L6_3 = L5_3 - L6_3
    L6_3 = #L6_3
    if L6_3 > 10.0 then
      return
    end
    L7_3 = L3_3.sale_value
    L7_3 = L7_3 * L1_3
    L8_3 = Utils
    L8_3 = L8_3.Framework
    L8_3 = L8_3.getPlayerItem
    L9_3 = L2_2
    L10_3 = A1_2.fish_id
    L11_3 = L1_3
    L8_3 = L8_3(L9_3, L10_3, L11_3)
    if L8_3 then
      L8_3 = Utils
      L8_3 = L8_3.Framework
      L8_3 = L8_3.giveAccountMoney
      L9_3 = L2_2
      L10_3 = L7_3
      L11_3 = L2_3.account
      L8_3(L9_3, L10_3, L11_3)
      L8_3 = TriggerClientEvent
      L9_3 = "jon_fishing_simulator:Notify"
      L10_3 = L2_2
      L11_3 = "success"
      L12_3 = Utils
      L12_3 = L12_3.translate
      L13_3 = "fish_store_sold"
      L12_3 = L12_3(L13_3)
      L13_3 = L12_3
      L12_3 = L12_3.format
      L14_3 = L1_3
      L15_3 = L3_3.name
      L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3 = L12_3(L13_3, L14_3, L15_3)
      L8_3(L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3)
      L8_3 = "UPDATE `fishing_simulator_users` SET total_money_earned = total_money_earned + @amount WHERE user_id = @user_id"
      L9_3 = Utils
      L9_3 = L9_3.Database
      L9_3 = L9_3.execute
      L10_3 = L8_3
      L11_3 = {}
      L11_3["@amount"] = L7_3
      L11_3["@user_id"] = A0_3
      L9_3(L10_3, L11_3)
      L9_3 = Utils
      L9_3 = L9_3.Webhook
      L9_3 = L9_3.sendWebhookMessage
      L10_3 = WebhookURL
      L11_3 = Utils
      L11_3 = L11_3.translate
      L12_3 = "logs_fish_sold"
      L11_3 = L11_3(L12_3)
      L12_3 = L11_3
      L11_3 = L11_3.format
      L13_3 = A1_2.fish_id
      L14_3 = L1_3
      L15_3 = L7_3
      L16_3 = Utils
      L16_3 = L16_3.Framework
      L16_3 = L16_3.getPlayerIdLog
      L17_3 = L2_2
      L16_3 = L16_3(L17_3)
      L17_3 = os
      L17_3 = L17_3.date
      L18_3 = [[

[]]
      L19_3 = Utils
      L19_3 = L19_3.translate
      L20_3 = "logs_date"
      L19_3 = L19_3(L20_3)
      L20_3 = "]: %d/%m/%Y ["
      L21_3 = Utils
      L21_3 = L21_3.translate
      L22_3 = "logs_hour"
      L21_3 = L21_3(L22_3)
      L22_3 = "]: %H:%M:%S"
      L18_3 = L18_3 .. L19_3 .. L20_3 .. L21_3 .. L22_3
      L17_3 = L17_3(L18_3)
      L16_3 = L16_3 .. L17_3
      L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3 = L11_3(L12_3, L13_3, L14_3, L15_3, L16_3)
      L9_3(L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3)
    else
      L8_3 = TriggerClientEvent
      L9_3 = "jon_fishing_simulator:Notify"
      L10_3 = L2_2
      L11_3 = "error"
      L12_3 = Utils
      L12_3 = L12_3.translate
      L13_3 = "fish_store_not_enough"
      L12_3 = L12_3(L13_3)
      L13_3 = L12_3
      L12_3 = L12_3.format
      L14_3 = L1_3
      L15_3 = L3_3.name
      L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3 = L12_3(L13_3, L14_3, L15_3)
      L8_3(L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:sellAllFishes"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:sellAllFishes"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3, L28_3, L29_3
    L1_3 = Config
    L1_3 = L1_3.fish_stores
    L2_3 = A0_2
    L1_3 = L1_3[L2_3]
    if not L1_3 then
      return
    end
    L2_3 = GetPlayerPed
    L3_3 = L2_2
    L2_3 = L2_3(L3_3)
    if not L2_3 then
      return
    end
    L3_3 = GetEntityCoords
    L4_3 = L2_3
    L3_3 = L3_3(L4_3)
    L4_3 = vector3
    L5_3 = L1_3.menu_location
    L5_3 = L5_3[1]
    L6_3 = L1_3.menu_location
    L6_3 = L6_3[2]
    L7_3 = L1_3.menu_location
    L7_3 = L7_3[3]
    L4_3 = L4_3(L5_3, L6_3, L7_3)
    L4_3 = L3_3 - L4_3
    L4_3 = #L4_3
    if L4_3 > 10.0 then
      return
    end
    L5_3 = Utils
    L5_3 = L5_3.Framework
    L5_3 = L5_3.getPlayerInventory
    L6_3 = L2_2
    L5_3 = L5_3(L6_3)
    if not L5_3 then
      return
    end
    L6_3 = {}
    L7_3 = pairs
    L8_3 = L5_3
    L7_3, L8_3, L9_3, L10_3 = L7_3(L8_3)
    for L11_3, L12_3 in L7_3, L8_3, L9_3, L10_3 do
      L13_3 = L12_3.name
      if L13_3 then
        L13_3 = L12_3.amount
        if L13_3 then
          L13_3 = L12_3.amount
          if L13_3 > 0 then
            L13_3 = Config
            L13_3 = L13_3.fishes_available
            L14_3 = L12_3.name
            L13_3 = L13_3[L14_3]
            if L13_3 then
              L13_3 = L12_3.name
              L14_3 = tonumber
              L15_3 = L12_3.amount
              L14_3 = L14_3(L15_3)
              L6_3[L13_3] = L14_3
            end
          end
        end
      end
    end
    L7_3 = 0
    L8_3 = {}
    L9_3 = pairs
    L10_3 = L1_3.fishes_to_sell
    L9_3, L10_3, L11_3, L12_3 = L9_3(L10_3)
    for L13_3, L14_3 in L9_3, L10_3, L11_3, L12_3 do
      L15_3 = L6_3[L14_3]
      if L15_3 and L15_3 > 0 then
        L16_3 = Utils
        L16_3 = L16_3.Framework
        L16_3 = L16_3.getPlayerItem
        L17_3 = L2_2
        L18_3 = L14_3
        L19_3 = L15_3
        L16_3 = L16_3(L17_3, L18_3, L19_3)
        if L16_3 then
          L16_3 = Config
          L16_3 = L16_3.fishes_available
          L16_3 = L16_3[L14_3]
          L16_3 = L16_3.sale_value
          L16_3 = L16_3 * L15_3
          L7_3 = L7_3 + L16_3
          L17_3 = table
          L17_3 = L17_3.insert
          L18_3 = L8_3
          L19_3 = {}
          L19_3.fish = L14_3
          L19_3.amount = L15_3
          L19_3.price = L16_3
          L17_3(L18_3, L19_3)
        end
      end
    end
    if L7_3 > 0 then
      L9_3 = Utils
      L9_3 = L9_3.Framework
      L9_3 = L9_3.giveAccountMoney
      L10_3 = L2_2
      L11_3 = L7_3
      L12_3 = L1_3.account
      L9_3(L10_3, L11_3, L12_3)
      L9_3 = TriggerClientEvent
      L10_3 = "jon_fishing_simulator:Notify"
      L11_3 = L2_2
      L12_3 = "success"
      L13_3 = Utils
      L13_3 = L13_3.translate
      L14_3 = "fish_store_all_sold"
      L13_3 = L13_3(L14_3)
      L14_3 = L13_3
      L13_3 = L13_3.format
      L15_3 = L7_3
      L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3, L28_3, L29_3 = L13_3(L14_3, L15_3)
      L9_3(L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3, L28_3, L29_3)
      L9_3 = "UPDATE `fishing_simulator_users` SET total_money_earned = total_money_earned + @amount WHERE user_id = @user_id"
      L10_3 = Utils
      L10_3 = L10_3.Database
      L10_3 = L10_3.execute
      L11_3 = L9_3
      L12_3 = {}
      L12_3["@amount"] = L7_3
      L12_3["@user_id"] = A0_3
      L10_3(L11_3, L12_3)
      L10_3 = ipairs
      L11_3 = L8_3
      L10_3, L11_3, L12_3, L13_3 = L10_3(L11_3)
      for L14_3, L15_3 in L10_3, L11_3, L12_3, L13_3 do
        L16_3 = Utils
        L16_3 = L16_3.Webhook
        L16_3 = L16_3.sendWebhookMessage
        L17_3 = WebhookURL
        L18_3 = Utils
        L18_3 = L18_3.translate
        L19_3 = "logs_fish_sold"
        L18_3 = L18_3(L19_3)
        L19_3 = L18_3
        L18_3 = L18_3.format
        L20_3 = L15_3.fish
        L21_3 = L15_3.amount
        L22_3 = L15_3.price
        L23_3 = Utils
        L23_3 = L23_3.Framework
        L23_3 = L23_3.getPlayerIdLog
        L24_3 = L2_2
        L23_3 = L23_3(L24_3)
        L24_3 = os
        L24_3 = L24_3.date
        L25_3 = [[

[]]
        L26_3 = Utils
        L26_3 = L26_3.translate
        L27_3 = "logs_date"
        L26_3 = L26_3(L27_3)
        L27_3 = "]: %d/%m/%Y ["
        L28_3 = Utils
        L28_3 = L28_3.translate
        L29_3 = "logs_hour"
        L28_3 = L28_3(L29_3)
        L29_3 = "]: %H:%M:%S"
        L25_3 = L25_3 .. L26_3 .. L27_3 .. L28_3 .. L29_3
        L24_3 = L24_3(L25_3)
        L23_3 = L23_3 .. L24_3
        L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3, L28_3, L29_3 = L18_3(L19_3, L20_3, L21_3, L22_3, L23_3)
        L16_3(L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3, L28_3, L29_3)
      end
    else
      L9_3 = TriggerClientEvent
      L10_3 = "jon_fishing_simulator:Notify"
      L11_3 = L2_2
      L12_3 = "error"
      L13_3 = Utils
      L13_3 = L13_3.translate
      L14_3 = "fish_store_nothing_sold"
      L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3, L28_3, L29_3 = L13_3(L14_3)
      L9_3(L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3, L28_3, L29_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:changeTheme"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:changeTheme"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = L4_1
  L3_2[L2_2] = nil
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = "SELECT * FROM `fishing_simulator_users` WHERE user_id = @user_id"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L4_3["@user_id"] = A0_3
    L2_3 = L2_3(L3_3, L4_3)
    L2_3 = L2_3[1]
    if nil == L2_3 then
      L3_3 = "INSERT INTO `fishing_simulator_users` (user_id,dark_theme) VALUES (@user_id,@dark_theme);"
      L4_3 = Utils
      L4_3 = L4_3.Database
      L4_3 = L4_3.execute
      L5_3 = L3_3
      L6_3 = {}
      L7_3 = A1_2.dark_theme
      L6_3["@dark_theme"] = L7_3
      L6_3["@user_id"] = A0_3
      L4_3(L5_3, L6_3)
    else
      L3_3 = "UPDATE `fishing_simulator_users` SET dark_theme = @dark_theme WHERE user_id = @user_id"
      L4_3 = Utils
      L4_3 = L4_3.Database
      L4_3 = L4_3.execute
      L5_3 = L3_3
      L6_3 = {}
      L7_3 = A1_2.dark_theme
      L6_3["@dark_theme"] = L7_3
      L6_3["@user_id"] = A0_3
      L4_3(L5_3, L6_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:joinTournament"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:joinTournament"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L1_3 = "SELECT id, location FROM `fishing_simulator_tournaments` WHERE timestamp = @timestamp"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L5_3 = A1_2.startTimeUnix
    L4_3["@timestamp"] = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    L2_3 = L2_3[1]
    if L2_3 then
      L3_3 = "SELECT * FROM `fishing_simulator_tournaments_users` WHERE user_id = @user_id and tournament_id = @tournament_id"
      L4_3 = Utils
      L4_3 = L4_3.Database
      L4_3 = L4_3.fetchAll
      L5_3 = L3_3
      L6_3 = {}
      L6_3["@user_id"] = A0_3
      L7_3 = L2_3.id
      L6_3["@tournament_id"] = L7_3
      L4_3 = L4_3(L5_3, L6_3)
      L4_3 = L4_3[1]
      if nil == L4_3 then
        L5_3 = tryGetFisherMoney
        L6_3 = A0_3
        L7_3 = Config
        L7_3 = L7_3.fishing_tournaments
        L7_3 = L7_3.entry_fee
        L8_3 = true
        L5_3 = L5_3(L6_3, L7_3, L8_3)
        if L5_3 then
          L5_3 = "INSERT INTO `fishing_simulator_tournaments_users` (user_id,tournament_id,user_name) VALUES (@user_id,@tournament_id,@user_name);"
          L6_3 = Utils
          L6_3 = L6_3.Database
          L6_3 = L6_3.execute
          L7_3 = L5_3
          L8_3 = {}
          L8_3["@user_id"] = A0_3
          L9_3 = L2_3.id
          L8_3["@tournament_id"] = L9_3
          L9_3 = Utils
          L9_3 = L9_3.Framework
          L9_3 = L9_3.getPlayerName
          L10_3 = A0_3
          L9_3 = L9_3(L10_3)
          L8_3["@user_name"] = L9_3
          L6_3(L7_3, L8_3)
          L6_3 = TriggerClientEvent
          L7_3 = "jon_fishing_simulator:Notify"
          L8_3 = L2_2
          L9_3 = "success"
          L10_3 = Utils
          L10_3 = L10_3.translate
          L11_3 = "tournament_joined"
          L10_3, L11_3 = L10_3(L11_3)
          L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
          L6_3 = TriggerClientEvent
          L7_3 = "jon_fishing_simulator:createTournamentBlip"
          L8_3 = L2_2
          L9_3 = json
          L9_3 = L9_3.decode
          L10_3 = L2_3.location
          L9_3, L10_3, L11_3 = L9_3(L10_3)
          L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
          L6_3 = openUI
          L7_3 = L2_2
          L8_3 = true
          L6_3(L7_3, L8_3)
        else
          L5_3 = TriggerClientEvent
          L6_3 = "jon_fishing_simulator:Notify"
          L7_3 = L2_2
          L8_3 = "error"
          L9_3 = Utils
          L9_3 = L9_3.translate
          L10_3 = "insufficient_money"
          L9_3, L10_3, L11_3 = L9_3(L10_3)
          L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
        end
      else
        L5_3 = TriggerClientEvent
        L6_3 = "jon_fishing_simulator:Notify"
        L7_3 = L2_2
        L8_3 = "error"
        L9_3 = Utils
        L9_3 = L9_3.translate
        L10_3 = "tournament_already_in"
        L9_3, L10_3, L11_3 = L9_3(L10_3)
        L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
      end
    else
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "tournament_not_available"
      L7_3, L8_3, L9_3, L10_3, L11_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = RegisterServerEvent
L15_1 = "jon_fishing_simulator:seeTournamentLocation"
L14_1(L15_1)
L14_1 = AddEventHandler
L15_1 = "jon_fishing_simulator:seeTournamentLocation"
function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = source
  L3_2 = Wrapper
  L4_2 = L2_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L1_3 = "SELECT id, location FROM `fishing_simulator_tournaments` WHERE timestamp = @timestamp"
    L2_3 = Utils
    L2_3 = L2_3.Database
    L2_3 = L2_3.fetchAll
    L3_3 = L1_3
    L4_3 = {}
    L5_3 = A1_2.startTimeUnix
    L4_3["@timestamp"] = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    L2_3 = L2_3[1]
    if L2_3 then
      L3_3 = "SELECT * FROM `fishing_simulator_tournaments_users` WHERE user_id = @user_id and tournament_id = @tournament_id"
      L4_3 = Utils
      L4_3 = L4_3.Database
      L4_3 = L4_3.fetchAll
      L5_3 = L3_3
      L6_3 = {}
      L6_3["@user_id"] = A0_3
      L7_3 = L2_3.id
      L6_3["@tournament_id"] = L7_3
      L4_3 = L4_3(L5_3, L6_3)
      L4_3 = L4_3[1]
      if L4_3 then
        L5_3 = TriggerClientEvent
        L6_3 = "jon_fishing_simulator:Notify"
        L7_3 = L2_2
        L8_3 = "success"
        L9_3 = Utils
        L9_3 = L9_3.translate
        L10_3 = "tournament_waypoint"
        L9_3, L10_3 = L9_3(L10_3)
        L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
        L5_3 = TriggerClientEvent
        L6_3 = "jon_fishing_simulator:createTournamentBlip"
        L7_3 = L2_2
        L8_3 = json
        L8_3 = L8_3.decode
        L9_3 = L2_3.location
        L8_3, L9_3, L10_3 = L8_3(L9_3)
        L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
        L5_3 = TriggerClientEvent
        L6_3 = "jon_fishing_simulator:closeUI"
        L7_3 = L2_2
        L5_3(L6_3, L7_3)
      else
        L5_3 = TriggerClientEvent
        L6_3 = "jon_fishing_simulator:Notify"
        L7_3 = L2_2
        L8_3 = "error"
        L9_3 = Utils
        L9_3 = L9_3.translate
        L10_3 = "tournament_not_in"
        L9_3, L10_3 = L9_3(L10_3)
        L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
      end
    else
      L3_3 = TriggerClientEvent
      L4_3 = "jon_fishing_simulator:Notify"
      L5_3 = L2_2
      L6_3 = "error"
      L7_3 = Utils
      L7_3 = L7_3.translate
      L8_3 = "tournament_not_available"
      L7_3, L8_3, L9_3, L10_3 = L7_3(L8_3)
      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
    end
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
L14_1 = Utils
L14_1 = L14_1.Callback
L14_1 = L14_1.RegisterServerCallback
L15_1 = "fishing_simulator:getTournamentScoreboard"
function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = Wrapper
  L4_2 = A0_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L1_3 = L9_1
    if not L1_3 then
      L1_3 = TriggerClientEvent
      L2_3 = "jon_fishing_simulator:Notify"
      L3_3 = A0_2
      L4_3 = "error"
      L5_3 = Utils
      L5_3 = L5_3.translate
      L6_3 = "tournament_not_found"
      L5_3, L6_3, L7_3, L8_3, L9_3 = L5_3(L6_3)
      L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
      L1_3 = A1_2
      L2_3 = {}
      L1_3(L2_3)
      return
    end
    L1_3 = json
    L1_3 = L1_3.decode
    L2_3 = L9_1.location
    L1_3 = L1_3(L2_3)
    L2_3 = GetEntityCoords
    L3_3 = GetPlayerPed
    L4_3 = A0_2
    L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3 = L3_3(L4_3)
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
    L3_3 = vector3
    L4_3 = L1_3[1]
    L5_3 = L1_3[2]
    L6_3 = L1_3[3]
    L3_3 = L3_3(L4_3, L5_3, L6_3)
    L3_3 = L2_3 - L3_3
    L3_3 = #L3_3
    L4_3 = Config
    L4_3 = L4_3.fishing_tournaments
    L4_3 = L4_3.radius
    if L3_3 > L4_3 then
      L4_3 = TriggerClientEvent
      L5_3 = "jon_fishing_simulator:Notify"
      L6_3 = A0_2
      L7_3 = "error"
      L8_3 = Utils
      L8_3 = L8_3.translate
      L9_3 = "tournament_not_found"
      L8_3, L9_3 = L8_3(L9_3)
      L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
      L4_3 = A1_2
      L5_3 = {}
      L4_3(L5_3)
      return
    end
    L4_3 = "SELECT * FROM `fishing_simulator_tournaments_users` WHERE tournament_id = @tournament_id"
    L5_3 = Utils
    L5_3 = L5_3.Database
    L5_3 = L5_3.fetchAll
    L6_3 = L4_3
    L7_3 = {}
    L8_3 = L9_1.id
    L7_3["@tournament_id"] = L8_3
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = A1_2
    L7_3 = L5_3
    L6_3(L7_3)
  end
  L3_2(L4_2, L5_2)
end
L14_1(L15_1, L16_1)
function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 and A1_2 > 0 then
    L3_2 = "UPDATE `fishing_simulator_users` SET money = money + @amount WHERE user_id = @user_id"
    L4_2 = Utils
    L4_2 = L4_2.Database
    L4_2 = L4_2.execute
    L5_2 = L3_2
    L6_2 = {}
    L6_2["@amount"] = A1_2
    L6_2["@user_id"] = A0_2
    L4_2(L5_2, L6_2)
    if A2_2 then
      L4_2 = "UPDATE `fishing_simulator_users` SET total_money_earned = total_money_earned + @amount WHERE user_id = @user_id"
      L5_2 = Utils
      L5_2 = L5_2.Database
      L5_2 = L5_2.execute
      L6_2 = L4_2
      L7_2 = {}
      L7_2["@amount"] = A1_2
      L7_2["@user_id"] = A0_2
      L5_2(L6_2, L7_2)
    end
  end
end
giveFisherMoney = L14_1
function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = "SELECT money FROM `fishing_simulator_users` WHERE user_id = @user_id"
  L4_2 = Utils
  L4_2 = L4_2.Database
  L4_2 = L4_2.fetchAll
  L5_2 = L3_2
  L6_2 = {}
  L6_2["@user_id"] = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2[1]
  if A1_2 > 0 and L4_2 then
    L5_2 = tonumber
    L6_2 = L4_2.money
    L5_2 = L5_2(L6_2)
    if A1_2 <= L5_2 then
      L5_2 = tonumber
      L6_2 = L4_2.money
      L5_2 = L5_2(L6_2)
      L5_2 = L5_2 - A1_2
      L6_2 = "UPDATE `fishing_simulator_users` SET money = @money WHERE user_id = @user_id"
      L7_2 = {}
      L7_2["@money"] = L5_2
      L7_2["@user_id"] = A0_2
      if A2_2 then
        L6_2 = "UPDATE `fishing_simulator_users` SET money = @money, total_money_spent = total_money_spent + @amount WHERE user_id = @user_id"
        L7_2["@amount"] = A1_2
      end
      L8_2 = Utils
      L8_2 = L8_2.Database
      L8_2 = L8_2.execute
      L9_2 = L6_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L8_2 = true
      return L8_2
  end
  else
    L5_2 = false
    return L5_2
  end
end
tryGetFisherMoney = L14_1
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L3_1
  if L2_2 then
    L2_2 = L1_1
    if not L2_2 then
      goto lbl_23
    end
  end
  L2_2 = L1_1
  if L2_2 then
    L2_2 = TriggerClientEvent
    L3_2 = "jon_fishing_simulator:Notify"
    L4_2 = A0_2
    L5_2 = "error"
    L6_2 = "The script requires 'jon_utils' in version "
    L7_2 = L0_1
    L8_2 = ", but you currently have version "
    L9_2 = Utils
    L9_2 = L9_2.Version
    L10_2 = ". Please update your 'jon_utils' script to the latest version: https://github.com/LeonardoSoares98/jon_utils/releases/latest/download/jon_utils.zip"
    L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  do return end
  ::lbl_23::
  L2_2 = L4_1
  L2_2 = L2_2[A0_2]
  if nil == L2_2 then
    L2_2 = L4_1
    L2_2[A0_2] = true
    L2_2 = Utils
    L2_2 = L2_2.Framework
    L2_2 = L2_2.getPlayerId
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A1_2
      L4_2 = L2_2
      L3_2(L4_2)
    else
      L3_2 = print
      L4_2 = "User not found: "
      L5_2 = A0_2
      L4_2 = L4_2 .. L5_2
      L3_2(L4_2)
    end
    L3_2 = SetTimeout
    L4_2 = 100
    function L5_2()
      local L0_3, L1_3
      L1_3 = A0_2
      L0_3 = L4_1
      L0_3[L1_3] = nil
    end
    L3_2(L4_2, L5_2)
  end
end
Wrapper = L14_1
function L14_1()
  local L0_2, L1_2
  L0_2 = Config
  L0_2 = L0_2.account
  if L0_2 then
    L0_2 = Config
    L0_2 = L0_2.account
    L0_2 = L0_2.fisher
    return L0_2
  else
    L0_2 = nil
    return L0_2
  end
end
getAccount = L14_1
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = "SELECT COUNT(id) as qtd FROM `fishing_simulator_vehicles` WHERE user_id = @user_id"
  L2_2 = Utils
  L2_2 = L2_2.Database
  L2_2 = L2_2.fetchAll
  L3_2 = L1_2
  L4_2 = {}
  L4_2["@user_id"] = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2[1]
    if L3_2 then
      L3_2 = L2_2[1]
      L3_2 = L3_2.qtd
      return L3_2
    end
  end
  L3_2 = 0
  return L3_2
end
getAmountOfVehicles = L14_1
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Config
  L1_2 = L1_2.max_garage_slots
  L2_2 = "SELECT boats_upgrade, vehicles_upgrade FROM `fishing_simulator_users` WHERE user_id = @user_id"
  L3_2 = Utils
  L3_2 = L3_2.Database
  L3_2 = L3_2.fetchAll
  L4_2 = L2_2
  L5_2 = {}
  L5_2["@user_id"] = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2[1]
    if L4_2 then
      L4_2 = Config
      L4_2 = L4_2.upgrades
      L4_2 = L4_2.boats
      L5_2 = L3_2[1]
      L5_2 = L5_2.boats_upgrade
      L4_2 = L4_2[L5_2]
      L5_2 = Config
      L5_2 = L5_2.upgrades
      L5_2 = L5_2.vehicles
      L6_2 = L3_2[1]
      L6_2 = L6_2.vehicles_upgrade
      L5_2 = L5_2[L6_2]
      if L4_2 then
        L6_2 = L4_2.level_reward
        L1_2 = L1_2 + L6_2
      end
      if L5_2 then
        L6_2 = L5_2.level_reward
        L1_2 = L1_2 + L6_2
      end
    end
  end
  return L1_2
end
getMaxGarageSlots = L14_1
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = 0
  if A0_2 then
    L2_2 = pairs
    L3_2 = A0_2
    L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
    for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
      L8_2 = Config
      L8_2 = L8_2.fishes_available
      L8_2 = L8_2[L6_2]
      if L8_2 then
        L9_2 = L8_2.weight
        L9_2 = L9_2 * L7_2
        L1_2 = L1_2 + L9_2
      else
        L9_2 = print
        L10_2 = "^8["
        L11_2 = GetCurrentResourceName
        L11_2 = L11_2()
        L12_2 = "]^3 item ^1"
        L13_2 = L6_2
        L14_2 = "^3 is in a property stock but it is not configured in config, please add it in the config.^7"
        L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
        L9_2(L10_2)
      end
    end
    return L1_2
  end
  L2_2 = 0
  return L2_2
end
getStockWeight = L14_1
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 0
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L1_2 = L1_2 + L7_2
  end
  return L1_2
end
getStockAmount = L14_1
function L14_1(A0_2)
  local L1_2
  L1_2 = Config
  L1_2 = L1_2.available_items_store
  L1_2 = L1_2.property
  L1_2 = L1_2[A0_2]
  L1_2 = L1_2.capacity
  return L1_2
end
getMaxStock = L14_1
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = getPlayerLevel
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = Config
  L4_2 = L4_2.max_loan_per_level
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    if L7_2 <= L2_2 then
      L1_2 = L8_2
    end
  end
  return L1_2
end
getMaxLoan = L14_1
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = "SELECT exp FROM `fishing_simulator_users` WHERE user_id = @user_id"
  L2_2 = Utils
  L2_2 = L2_2.Database
  L2_2 = L2_2.fetchAll
  L3_2 = L1_2
  L4_2 = {}
  L4_2["@user_id"] = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2[1]
  L3_2 = 0
  if L2_2 then
    L4_2 = pairs
    L5_2 = Config
    L5_2 = L5_2.required_xp_to_levelup
    L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
    for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
      L10_2 = tonumber
      L11_2 = L2_2.exp
      L10_2 = L10_2(L11_2)
      if L9_2 <= L10_2 then
        L3_2 = L8_2
      else
        return L3_2
      end
    end
  end
  return L3_2
end
getPlayerLevel = L14_1
L14_1 = false
function L15_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L0_2 = Config
  L0_2 = L0_2.fishing_tournaments
  L0_2 = L0_2.enabled
  if false == L0_2 then
    L0_2 = nil
    return L0_2
  end
  L0_2 = os
  L0_2 = L0_2.time
  L0_2 = L0_2()
  L1_2 = os
  L1_2 = L1_2.date
  L2_2 = "*t"
  L3_2 = L0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.hour
  L2_2 = L2_2 * 3600
  L3_2 = L1_2.min
  L3_2 = L3_2 * 60
  L2_2 = L2_2 + L3_2
  L3_2 = L1_2.sec
  L2_2 = L2_2 + L3_2
  L3_2 = {}
  L4_2 = "Sunday"
  L5_2 = "Monday"
  L6_2 = "Tuesday"
  L7_2 = "Wednesday"
  L8_2 = "Thursday"
  L9_2 = "Friday"
  L10_2 = "Saturday"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L3_2[7] = L10_2
  L4_2 = nil
  L5_2 = 0
  L6_2 = 6
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L1_2.wday
    L9_2 = L9_2 + L8_2
    L9_2 = L9_2 - 1
    L9_2 = L9_2 % 7
    L9_2 = L9_2 + 1
    L10_2 = L3_2[L9_2]
    L11_2 = Config
    L11_2 = L11_2.fishing_tournaments
    L11_2 = L11_2.schedule
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = ipairs
      L13_2 = L11_2
      L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2)
      for L16_2, L17_2 in L12_2, L13_2, L14_2, L15_2 do
        L18_2 = L17_2[1]
        L18_2 = L18_2 * 3600
        L19_2 = L17_2[2]
        L19_2 = L19_2 * 60
        L18_2 = L18_2 + L19_2
        L19_2 = L18_2 - L2_2
        L19_2 = L0_2 + L19_2
        L20_2 = L8_2 * 86400
        L19_2 = L19_2 + L20_2
        L20_2 = L19_2 - L0_2
        if L20_2 > 0 then
          L20_2 = L19_2 - L0_2
          L21_2 = Config
          L21_2 = L21_2.fishing_tournaments
          L21_2 = L21_2.alert_time_before_start
          L21_2 = L21_2 * 3600
          if L20_2 < L21_2 then
            if nil ~= L4_2 then
              L20_2 = L4_2.startTimeUnix
              if not (L19_2 < L20_2) then
                goto lbl_128
              end
            end
            L20_2 = {}
            L20_2.day = L10_2
            L21_2 = 0 == L8_2
            L20_2.isToday = L21_2
            L21_2 = os
            L21_2 = L21_2.date
            L22_2 = "%Y-%m-%d %H:%M:%S"
            L23_2 = L19_2
            L21_2 = L21_2(L22_2, L23_2)
            L20_2.startTime = L21_2
            L20_2.startTimeUnix = L19_2
            L21_2 = Config
            L21_2 = L21_2.fishing_tournaments
            L21_2 = L21_2.entry_fee
            L20_2.entryFee = L21_2
            L21_2 = Config
            L21_2 = L21_2.fishing_tournaments
            L21_2 = L21_2.event_duration
            L20_2.duration = L21_2
            L21_2 = Config
            L21_2 = L21_2.fishing_tournaments
            L21_2 = L21_2.prizes
            L20_2.prizes = L21_2
            L21_2 = Config
            L21_2 = L21_2.fishing_tournaments
            L21_2 = L21_2.fish_values
            L20_2.fishValues = L21_2
            L4_2 = L20_2
          end
        end
        ::lbl_128::
      end
    end
  end
  L5_2 = 60
  L6_2 = 0
  while true do
    L7_2 = L14_1
    if not (L7_2 and L5_2 > L6_2) then
      break
    end
    L7_2 = Wait
    L8_2 = 10
    L7_2(L8_2)
    L6_2 = L6_2 + 1
  end
  if L4_2 then
    L7_2 = true
    L14_1 = L7_2
    L7_2 = "SELECT id, location FROM `fishing_simulator_tournaments` WHERE timestamp = @timestamp"
    L8_2 = Utils
    L8_2 = L8_2.Database
    L8_2 = L8_2.fetchAll
    L9_2 = L7_2
    L10_2 = {}
    L11_2 = L4_2.startTimeUnix
    L10_2["@timestamp"] = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L8_2 = L8_2[1]
    if not L8_2 then
      L9_2 = Config
      L9_2 = L9_2.fishing_tournaments
      L9_2 = L9_2.locations
      L10_2 = math
      L10_2 = L10_2.random
      L11_2 = Config
      L11_2 = L11_2.fishing_tournaments
      L11_2 = L11_2.locations
      L11_2 = #L11_2
      L10_2 = L10_2(L11_2)
      L9_2 = L9_2[L10_2]
      L10_2 = "INSERT INTO `fishing_simulator_tournaments` (location, timestamp) VALUES (@location, @timestamp);"
      L11_2 = Utils
      L11_2 = L11_2.Database
      L11_2 = L11_2.fetchAll
      L12_2 = L10_2
      L13_2 = {}
      L14_2 = json
      L14_2 = L14_2.encode
      L15_2 = L9_2
      L14_2 = L14_2(L15_2)
      L13_2["@location"] = L14_2
      L14_2 = L4_2.startTimeUnix
      L13_2["@timestamp"] = L14_2
      L11_2(L12_2, L13_2)
      L4_2.location = L9_2
    else
      L9_2 = json
      L9_2 = L9_2.decode
      L10_2 = L8_2.location
      L9_2 = L9_2(L10_2)
      L4_2.location = L9_2
    end
    L9_2 = false
    L14_1 = L9_2
  end
  return L4_2
end
getNextTournamentData = L15_1
function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = "DELETE FROM `fishing_simulator_users` WHERE user_id = @user_id;"
  L2_2 = Utils
  L2_2 = L2_2.Database
  L2_2 = L2_2.execute
  L3_2 = L1_2
  L4_2 = {}
  L4_2["@user_id"] = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = "DELETE FROM `fishing_simulator_fishes_caught` WHERE user_id = @user_id;"
  L3_2 = Utils
  L3_2 = L3_2.Database
  L3_2 = L3_2.execute
  L4_2 = L2_2
  L5_2 = {}
  L5_2["@user_id"] = A0_2
  L3_2(L4_2, L5_2)
  L3_2 = "DELETE FROM `fishing_simulator_loans` WHERE user_id = @user_id;"
  L4_2 = Utils
  L4_2 = L4_2.Database
  L4_2 = L4_2.execute
  L5_2 = L3_2
  L6_2 = {}
  L6_2["@user_id"] = A0_2
  L4_2(L5_2, L6_2)
  L4_2 = "DELETE FROM `fishing_simulator_properties` WHERE user_id = @user_id;"
  L5_2 = Utils
  L5_2 = L5_2.Database
  L5_2 = L5_2.execute
  L6_2 = L4_2
  L7_2 = {}
  L7_2["@user_id"] = A0_2
  L5_2(L6_2, L7_2)
  L5_2 = "DELETE FROM `fishing_simulator_vehicles` WHERE user_id = @user_id;"
  L6_2 = Utils
  L6_2 = L6_2.Database
  L6_2 = L6_2.execute
  L7_2 = L5_2
  L8_2 = {}
  L8_2["@user_id"] = A0_2
  L6_2(L7_2, L8_2)
end
deleteAllUserData = L15_1
function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Config
  L1_2 = L1_2.job
  L1_2 = Config
  L1_2 = L1_2.job
  L1_2 = type
  L2_2 = Config
  L2_2 = L2_2.job
  L1_2 = L1_2(L2_2)
  if "table" == L1_2 then
    L1_2 = Config
    L1_2 = L1_2.job
    L1_2 = #L1_2
  end
  L1_2 = Config
  L1_2 = L1_2.job
  L1_2 = type
  L2_2 = Config
  L2_2 = L2_2.job
  L1_2 = L1_2(L2_2)
  if "string" == L1_2 then
    L1_2 = Utils
    L1_2 = L1_2.Framework
    L1_2 = L1_2.hasJobs
    L2_2 = A0_2
    L3_2 = {}
    L4_2 = Config
    L4_2 = L4_2.job
    L3_2[1] = L4_2
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      goto lbl_58
    end
  end
  L1_2 = type
  L2_2 = Config
  L2_2 = L2_2.job
  L1_2 = L1_2(L2_2)
  L1_2 = Utils
  L1_2 = L1_2.Framework
  L1_2 = L1_2.hasJobs
  L2_2 = A0_2
  L3_2 = Config
  L3_2 = L3_2.job
  L1_2 = nil == L1_2 or L1_2
  ::lbl_58::
  return L1_2
end
hasFisherJob = L15_1
function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = {}
  L3_2 = Utils
  L3_2 = L3_2.Framework
  L3_2 = L3_2.getPlayerId
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = onAccessLocation
  L5_2 = A0_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L4_2 = hasFisherJob
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = "SELECT * FROM `fishing_simulator_users` WHERE user_id = @user_id"
    L5_2 = Utils
    L5_2 = L5_2.Database
    L5_2 = L5_2.fetchAll
    L6_2 = L4_2
    L7_2 = {}
    L7_2["@user_id"] = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2[1]
    L2_2.fishing_simulator_users = L5_2
    L5_2 = L2_2.fishing_simulator_users
    if nil == L5_2 then
      L5_2 = beforeAccessLocation
      L6_2 = A0_2
      L7_2 = L3_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = "INSERT INTO `fishing_simulator_users` (user_id) VALUES (@user_id);"
        L6_2 = Utils
        L6_2 = L6_2.Database
        L6_2 = L6_2.execute
        L7_2 = L5_2
        L8_2 = {}
        L8_2["@user_id"] = L3_2
        L6_2(L7_2, L8_2)
        L6_2 = "SELECT * FROM `fishing_simulator_users` WHERE user_id = @user_id"
        L7_2 = Utils
        L7_2 = L7_2.Database
        L7_2 = L7_2.fetchAll
        L8_2 = L6_2
        L9_2 = {}
        L9_2["@user_id"] = L3_2
        L7_2 = L7_2(L8_2, L9_2)
        L7_2 = L7_2[1]
        L2_2.fishing_simulator_users = L7_2
      else
        return
      end
    else
      L5_2 = L2_2.fishing_simulator_users
      L5_2 = L5_2.loan_notify
      if 1 == L5_2 then
        L5_2 = TriggerClientEvent
        L6_2 = "jon_fishing_simulator:Notify"
        L7_2 = A0_2
        L8_2 = "info"
        L9_2 = Utils
        L9_2 = L9_2.translate
        L10_2 = "no_loan_money"
        L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L9_2(L10_2)
        L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
        L5_2 = deleteAllUserData
        L6_2 = L3_2
        L5_2(L6_2)
        L5_2 = "INSERT INTO `fishing_simulator_users` (user_id) VALUES (@user_id);"
        L6_2 = Utils
        L6_2 = L6_2.Database
        L6_2 = L6_2.execute
        L7_2 = L5_2
        L8_2 = {}
        L8_2["@user_id"] = L3_2
        L6_2(L7_2, L8_2)
        L6_2 = "SELECT * FROM `fishing_simulator_users` WHERE user_id = @user_id"
        L7_2 = Utils
        L7_2 = L7_2.Database
        L7_2 = L7_2.fetchAll
        L8_2 = L6_2
        L9_2 = {}
        L9_2["@user_id"] = L3_2
        L7_2 = L7_2(L8_2, L9_2)
        L7_2 = L7_2[1]
        L2_2.fishing_simulator_users = L7_2
      end
    end
    L5_2 = "SELECT * FROM `fishing_simulator_fishes_caught` WHERE user_id = @user_id"
    L6_2 = Utils
    L6_2 = L6_2.Database
    L6_2 = L6_2.fetchAll
    L7_2 = L5_2
    L8_2 = {}
    L8_2["@user_id"] = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L2_2.fishing_simulator_fishes_caught = L6_2
    L6_2 = "SELECT * FROM `fishing_simulator_available_contracts` WHERE progress IS NULL OR progress = @user_id"
    L7_2 = Utils
    L7_2 = L7_2.Database
    L7_2 = L7_2.fetchAll
    L8_2 = L6_2
    L9_2 = {}
    L9_2["@user_id"] = L3_2
    L7_2 = L7_2(L8_2, L9_2)
    L2_2.fishing_simulator_available_contracts = L7_2
    L7_2 = "SELECT * FROM `fishing_simulator_available_dives` WHERE progress IS NULL OR progress = @user_id"
    L8_2 = Utils
    L8_2 = L8_2.Database
    L8_2 = L8_2.fetchAll
    L9_2 = L7_2
    L10_2 = {}
    L10_2["@user_id"] = L3_2
    L8_2 = L8_2(L9_2, L10_2)
    L2_2.fishing_simulator_available_dives = L8_2
    L8_2 = "SELECT * FROM `fishing_simulator_loans` WHERE user_id = @user_id"
    L9_2 = Utils
    L9_2 = L9_2.Database
    L9_2 = L9_2.fetchAll
    L10_2 = L8_2
    L11_2 = {}
    L11_2["@user_id"] = L3_2
    L9_2 = L9_2(L10_2, L11_2)
    L2_2.fishing_simulator_loans = L9_2
    L9_2 = Utils
    L9_2 = L9_2.Framework
    L9_2 = L9_2.getPlayerAccountMoney
    L10_2 = A0_2
    L11_2 = getAccount
    L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L11_2()
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
    L2_2.available_money = L9_2
    L9_2 = "SELECT * FROM `fishing_simulator_vehicles` WHERE user_id = @user_id"
    L10_2 = Utils
    L10_2 = L10_2.Database
    L10_2 = L10_2.fetchAll
    L11_2 = L9_2
    L12_2 = {}
    L12_2["@user_id"] = L3_2
    L10_2 = L10_2(L11_2, L12_2)
    L2_2.fishing_simulator_vehicles = L10_2
    L10_2 = getMaxGarageSlots
    L11_2 = L3_2
    L10_2 = L10_2(L11_2)
    L2_2.max_garage_slots = L10_2
    L10_2 = "SELECT * FROM `fishing_simulator_properties` WHERE user_id = @user_id"
    L11_2 = Utils
    L11_2 = L11_2.Database
    L11_2 = L11_2.fetchAll
    L12_2 = L10_2
    L13_2 = {}
    L13_2["@user_id"] = L3_2
    L11_2 = L11_2(L12_2, L13_2)
    L2_2.fishing_simulator_properties = L11_2
    L11_2 = pairs
    L12_2 = L2_2.fishing_simulator_properties
    L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
    for L15_2, L16_2 in L11_2, L12_2, L13_2, L14_2 do
      L17_2 = json
      L17_2 = L17_2.decode
      L18_2 = L16_2.stock
      L17_2 = L17_2(L18_2)
      L16_2.stock = L17_2
      L17_2 = L16_2.stock
      if L17_2 then
        L17_2 = getStockWeight
        L18_2 = L16_2.stock
        L17_2 = L17_2(L18_2)
        if L17_2 then
          goto lbl_189
        end
      end
      L17_2 = 0
      ::lbl_189::
      L16_2.stock_weight = L17_2
    end
    L11_2 = Utils
    L11_2 = L11_2.Framework
    L11_2 = L11_2.getPlayerInventory
    L12_2 = A0_2
    L11_2 = L11_2(L12_2)
    L12_2 = {}
    L2_2.player_inventory = L12_2
    L12_2 = pairs
    L13_2 = L11_2
    L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2)
    for L16_2, L17_2 in L12_2, L13_2, L14_2, L15_2 do
      L18_2 = Config
      L18_2 = L18_2.fishes_available
      L19_2 = L17_2.name
      L18_2 = L18_2[L19_2]
      if L18_2 then
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L2_2.player_inventory
        L20_2 = L17_2
        L18_2(L19_2, L20_2)
      end
    end
    L12_2 = getNextTournamentData
    L12_2 = L12_2()
    L2_2.next_tournament = L12_2
    L12_2 = L2_2.next_tournament
    if L12_2 then
      L12_2 = L2_2.next_tournament
      L12_2.joined = false
      L12_2 = "SELECT id, location FROM `fishing_simulator_tournaments` WHERE timestamp = @timestamp"
      L13_2 = Utils
      L13_2 = L13_2.Database
      L13_2 = L13_2.fetchAll
      L14_2 = L12_2
      L15_2 = {}
      L16_2 = L2_2.next_tournament
      L16_2 = L16_2.startTimeUnix
      L15_2["@timestamp"] = L16_2
      L13_2 = L13_2(L14_2, L15_2)
      L13_2 = L13_2[1]
      if L13_2 then
        L14_2 = "SELECT * FROM `fishing_simulator_tournaments_users` WHERE user_id = @user_id and tournament_id = @tournament_id"
        L15_2 = Utils
        L15_2 = L15_2.Database
        L15_2 = L15_2.fetchAll
        L16_2 = L14_2
        L17_2 = {}
        L17_2["@user_id"] = L3_2
        L18_2 = L13_2.id
        L17_2["@tournament_id"] = L18_2
        L15_2 = L15_2(L16_2, L17_2)
        L15_2 = L15_2[1]
        if L15_2 then
          L16_2 = L2_2.next_tournament
          L16_2.joined = true
        end
      end
    end
    L12_2 = Utils
    L12_2 = L12_2.Framework
    L12_2 = L12_2.getTopFishers
    L12_2 = L12_2()
    L2_2.top_users = L12_2
    L12_2 = {}
    L2_2.config = L12_2
    L12_2 = L2_2.config
    L13_2 = Utils
    L13_2 = L13_2.Table
    L13_2 = L13_2.deepCopy
    L14_2 = Config
    L14_2 = L14_2.required_xp_to_levelup
    L13_2 = L13_2(L14_2)
    L12_2.required_xp_to_levelup = L13_2
    L12_2 = L2_2.config
    L13_2 = Utils
    L13_2 = L13_2.Table
    L13_2 = L13_2.deepCopy
    L14_2 = Config
    L14_2 = L14_2.max_loan_per_level
    L13_2 = L13_2(L14_2)
    L12_2.max_loan_per_level = L13_2
    L12_2 = L2_2.config
    L13_2 = Utils
    L13_2 = L13_2.Table
    L13_2 = L13_2.deepCopy
    L14_2 = Config
    L14_2 = L14_2.loans
    L13_2 = L13_2(L14_2)
    L12_2.loans = L13_2
    L12_2 = L2_2.config
    L13_2 = Utils
    L13_2 = L13_2.Table
    L13_2 = L13_2.deepCopy
    L14_2 = Config
    L14_2 = L14_2.available_contracts
    L14_2 = L14_2.definitions
    L13_2 = L13_2(L14_2)
    L12_2.contracts = L13_2
    L12_2 = L2_2.config
    L13_2 = Utils
    L13_2 = L13_2.Table
    L13_2 = L13_2.deepCopy
    L14_2 = Config
    L14_2 = L14_2.available_dives
    L14_2 = L14_2.definitions
    L13_2 = L13_2(L14_2)
    L12_2.dives = L13_2
    L12_2 = L2_2.config
    L13_2 = Utils
    L13_2 = L13_2.Table
    L13_2 = L13_2.deepCopy
    L14_2 = Config
    L14_2 = L14_2.upgrades
    L13_2 = L13_2(L14_2)
    L12_2.upgrades = L13_2
    L12_2 = L2_2.config
    L13_2 = Utils
    L13_2 = L13_2.Table
    L13_2 = L13_2.deepCopy
    L14_2 = Config
    L14_2 = L14_2.equipments_upgrades
    L13_2 = L13_2(L14_2)
    L12_2.equipments_upgrades = L13_2
    L12_2 = L2_2.config
    L13_2 = Utils
    L13_2 = L13_2.Table
    L13_2 = L13_2.deepCopy
    L14_2 = Config
    L14_2 = L14_2.fishes_available
    L13_2 = L13_2(L14_2)
    L12_2.fishes_available = L13_2
    L12_2 = L2_2.config
    L13_2 = Config
    L13_2 = L13_2.disable_loans
    L12_2.disable_loans = L13_2
    L12_2 = L2_2.config
    L13_2 = getMaxLoan
    L14_2 = L3_2
    L13_2 = L13_2(L14_2)
    L12_2.max_loan = L13_2
    L12_2 = L2_2.config
    L13_2 = getPlayerLevel
    L14_2 = L3_2
    L13_2 = L13_2(L14_2)
    L12_2.player_level = L13_2
    L12_2 = TriggerClientEvent
    L13_2 = "jon_fishing_simulator:open"
    L14_2 = A0_2
    L15_2 = L2_2
    L16_2 = A1_2
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = L5_1
    L12_2[A0_2] = true
  else
    L4_2 = TriggerClientEvent
    L5_2 = "jon_fishing_simulator:Notify"
    L6_2 = A0_2
    L7_2 = "error"
    L8_2 = Utils
    L8_2 = L8_2.translate
    L9_2 = "no_permission"
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L8_2(L9_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  end
end
openUI = L15_1
function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = Utils
  L2_2 = L2_2.Framework
  L2_2 = L2_2.getPlayerId
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = "SELECT * FROM `fishing_simulator_properties` WHERE property = @property and user_id = @user_id"
  L5_2 = Utils
  L5_2 = L5_2.Database
  L5_2 = L5_2.fetchAll
  L6_2 = L4_2
  L7_2 = {}
  L7_2["@property"] = A1_2
  L7_2["@user_id"] = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2[1]
  if L5_2 then
    L6_2 = "SELECT * FROM `fishing_simulator_users` WHERE user_id = @user_id"
    L7_2 = Utils
    L7_2 = L7_2.Database
    L7_2 = L7_2.fetchAll
    L8_2 = L6_2
    L9_2 = {}
    L9_2["@user_id"] = L2_2
    L7_2 = L7_2(L8_2, L9_2)
    L7_2 = L7_2[1]
    L3_2.fishing_simulator_users = L7_2
    L7_2 = L3_2.fishing_simulator_users
    if nil == L7_2 then
      return
    end
    L7_2 = {}
    L3_2.config = L7_2
    L7_2 = L3_2.config
    L8_2 = getPlayerLevel
    L9_2 = L2_2
    L8_2 = L8_2(L9_2)
    L7_2.player_level = L8_2
    L7_2 = L3_2.config
    L8_2 = Utils
    L8_2 = L8_2.Table
    L8_2 = L8_2.deepCopy
    L9_2 = Config
    L9_2 = L9_2.available_items_store
    L8_2 = L8_2(L9_2)
    L7_2.available_items_store = L8_2
    L7_2 = L3_2.config
    L8_2 = Utils
    L8_2 = L8_2.Table
    L8_2 = L8_2.deepCopy
    L9_2 = Config
    L9_2 = L9_2.fishes_available
    L8_2 = L8_2(L9_2)
    L7_2.fishes_available = L8_2
    L7_2 = Utils
    L7_2 = L7_2.Framework
    L7_2 = L7_2.getPlayerInventory
    L8_2 = A0_2
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L3_2.player_inventory = L8_2
    L8_2 = pairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
    for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do
      L14_2 = Config
      L14_2 = L14_2.fishes_available
      L15_2 = L13_2.name
      L14_2 = L14_2[L15_2]
      if L14_2 then
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L3_2.player_inventory
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      end
    end
    L8_2 = json
    L8_2 = L8_2.decode
    L9_2 = L5_2.stock
    L8_2 = L8_2(L9_2)
    L5_2.stock = L8_2
    L8_2 = L5_2.stock
    if L8_2 then
      L8_2 = getStockWeight
      L9_2 = L5_2.stock
      L8_2 = L8_2(L9_2)
      if L8_2 then
        goto lbl_100
      end
    end
    L8_2 = 0
    ::lbl_100::
    L5_2.stock_weight = L8_2
    L8_2 = Config
    L8_2 = L8_2.available_items_store
    L8_2 = L8_2.property
    L9_2 = L5_2.property
    L8_2 = L8_2[L9_2]
    L8_2 = L8_2.name
    L5_2.name = L8_2
    L8_2 = TriggerClientEvent
    L9_2 = "jon_fishing_simulator:openProperty"
    L10_2 = A0_2
    L11_2 = L3_2
    L12_2 = L5_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  else
    L6_2 = TriggerClientEvent
    L7_2 = "jon_fishing_simulator:Notify"
    L8_2 = A0_2
    L9_2 = "error"
    L10_2 = Utils
    L10_2 = L10_2.translate
    L11_2 = "property_not_owned"
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  end
end
openPropertyUI = L15_1
function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = Utils
  L2_2 = L2_2.Framework
  L2_2 = L2_2.getPlayerId
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = "SELECT * FROM `fishing_simulator_users` WHERE user_id = @user_id"
  L5_2 = Utils
  L5_2 = L5_2.Database
  L5_2 = L5_2.fetchAll
  L6_2 = L4_2
  L7_2 = {}
  L7_2["@user_id"] = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2[1]
  L3_2.fishing_simulator_users = L5_2
  L5_2 = L3_2.fishing_simulator_users
  if nil == L5_2 then
    L5_2 = beforeAccessLocation
    L6_2 = A0_2
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = "INSERT INTO `fishing_simulator_users` (user_id) VALUES (@user_id);"
      L6_2 = Utils
      L6_2 = L6_2.Database
      L6_2 = L6_2.execute
      L7_2 = L5_2
      L8_2 = {}
      L8_2["@user_id"] = L2_2
      L6_2(L7_2, L8_2)
      L6_2 = "SELECT * FROM `fishing_simulator_users` WHERE user_id = @user_id"
      L7_2 = Utils
      L7_2 = L7_2.Database
      L7_2 = L7_2.fetchAll
      L8_2 = L6_2
      L9_2 = {}
      L9_2["@user_id"] = L2_2
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2[1]
      L3_2.fishing_simulator_users = L7_2
    else
      return
    end
  end
  L5_2 = Utils
  L5_2 = L5_2.Table
  L5_2 = L5_2.deepCopy
  L6_2 = Config
  L6_2 = L6_2.fish_stores
  L6_2 = L6_2[A1_2]
  L5_2 = L5_2(L6_2)
  L3_2.store_data = L5_2
  L5_2 = Utils
  L5_2 = L5_2.Table
  L5_2 = L5_2.deepCopy
  L6_2 = Config
  L6_2 = L6_2.fishes_available
  L5_2 = L5_2(L6_2)
  L3_2.fishes_available = L5_2
  L5_2 = getPlayerLevel
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  L3_2.player_level = L5_2
  L5_2 = Utils
  L5_2 = L5_2.Framework
  L5_2 = L5_2.getPlayerAccountMoney
  L6_2 = A0_2
  L7_2 = getAccount
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L7_2()
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L3_2.available_money = L5_2
  L5_2 = Utils
  L5_2 = L5_2.Framework
  L5_2 = L5_2.getPlayerInventory
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L3_2.items_in_inventory = L6_2
  L6_2 = pairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
    L12_2 = L11_2.name
    if L12_2 then
      L12_2 = L11_2.amount
      if L12_2 then
        L12_2 = L11_2.amount
        if L12_2 > 0 then
          L12_2 = Config
          L12_2 = L12_2.fishes_available
          L13_2 = L11_2.name
          L12_2 = L12_2[L13_2]
          if not L12_2 then
            L12_2 = L3_2.store_data
            L12_2 = L12_2.items_to_sell
            L13_2 = L11_2.name
            L12_2 = L12_2[L13_2]
            if not L12_2 then
              goto lbl_116
            end
          end
          L12_2 = L3_2.items_in_inventory
          L13_2 = L11_2.name
          L14_2 = tonumber
          L15_2 = L11_2.amount
          L14_2 = L14_2(L15_2)
          L12_2[L13_2] = L14_2
        end
      end
    end
    ::lbl_116::
  end
  L6_2 = TriggerClientEvent
  L7_2 = "jon_fishing_simulator:openStore"
  L8_2 = A0_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
end
openFishStoreUI = L15_1
L15_1 = {}
L16_1 = {}
L17_1 = Utils
L17_1 = L17_1.Callback
L17_1 = L17_1.RegisterServerCallback
L18_1 = "fishing_simulator:getDataFishing"
function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = Wrapper
  L5_2 = L3_2
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L1_3 = isAreaValid
    L2_3 = A2_2
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      L1_3 = print
      L2_3 = "fishing_simulator:getDataFishing: Invalid area: "
      L3_3 = A2_2
      if not L3_3 then
        L3_3 = "undefined"
      end
      L2_3 = L2_3 .. L3_3
      L1_3(L2_3)
      return
    end
    L1_3 = hasFisherJob
    L2_3 = L3_2
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      L1_3 = TriggerClientEvent
      L2_3 = "jon_fishing_simulator:Notify"
      L3_3 = L3_2
      L4_3 = "error"
      L5_3 = Utils
      L5_3 = L5_3.translate
      L6_3 = "no_permission"
      L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L5_3(L6_3)
      L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
      return
    end
    L1_3 = L12_1
    L1_3 = L1_3[A0_3]
    if not L1_3 then
      L1_3 = L12_1
      L2_3 = {}
      L1_3[A0_3] = L2_3
    end
    L1_3 = pairs
    L2_3 = L13_1
    L1_3, L2_3, L3_3, L4_3 = L1_3(L2_3)
    for L5_3, L6_3 in L1_3, L2_3, L3_3, L4_3 do
      L7_3 = L12_1
      L7_3 = L7_3[A0_3]
      L7_3 = L7_3[L6_3]
      if L7_3 then
        L7_3 = Utils
        L7_3 = L7_3.Framework
        L7_3 = L7_3.playerHasItem
        L8_3 = L3_2
        L9_3 = L12_1
        L9_3 = L9_3[A0_3]
        L9_3 = L9_3[L6_3]
        L9_3 = L9_3.item
        L10_3 = 1
        L7_3 = L7_3(L8_3, L9_3, L10_3)
        if L7_3 then
          goto lbl_71
        end
      end
      L7_3 = TriggerClientEvent
      L8_3 = "jon_fishing_simulator:Notify"
      L9_3 = L3_2
      L10_3 = "error"
      L11_3 = Utils
      L11_3 = L11_3.translate
      L12_3 = "missing_equipments."
      L13_3 = L6_3
      L12_3 = L12_3 .. L13_3
      L11_3, L12_3, L13_3 = L11_3(L12_3)
      L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
      do return end
      ::lbl_71::
    end
    L1_3 = Utils
    L1_3 = L1_3.Framework
    L1_3 = L1_3.getPlayerItem
    L2_3 = L3_2
    L3_3 = L12_1
    L3_3 = L3_3[A0_3]
    L3_3 = L3_3.bait
    L3_3 = L3_3.item
    L4_3 = 1
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = getDataFishing
    L2_3 = A0_3
    L1_3 = L1_3(L2_3)
    L2_3 = getTimeToHook
    L3_3 = L12_1
    L3_3 = L3_3[A0_3]
    L3_3 = L3_3.hook
    L3_3 = L3_3.item
    L2_3 = L2_3(L3_3)
    L3_3 = getTimeToBait
    L4_3 = L12_1
    L4_3 = L4_3[A0_3]
    L4_3 = L4_3.bait
    L4_3 = L4_3.item
    L3_3 = L3_3(L4_3)
    L5_3 = L3_2
    L4_3 = L15_1
    L6_3 = {}
    L6_3.time_hook = L2_3
    L6_3.time_bait = L3_3
    L4_3[L5_3] = L6_3
    L4_3 = A1_2
    L5_3 = {}
    L5_3.fishing_simulator_user = L1_3
    L6_3 = L12_1
    L6_3 = L6_3[A0_3]
    L5_3.selected_equipments = L6_3
    L5_3.time_hook = L2_3
    L5_3.time_bait = L3_3
    L4_3(L5_3)
  end
  L4_2(L5_2, L6_2)
end
L17_1(L18_1, L19_1)
L17_1 = RegisterServerEvent
L18_1 = "jon_fishing_simulator:fishingInitialized"
L17_1(L18_1)
L17_1 = AddEventHandler
L18_1 = "jon_fishing_simulator:fishingInitialized"
function L19_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L1_2 = source
  L0_2 = L15_1
  L0_2 = L0_2[L1_2]
  if not L0_2 then
    L0_2 = Utils
    L0_2 = L0_2.Framework
    L0_2 = L0_2.getPlayerId
    L1_2 = source
    L0_2 = L0_2(L1_2)
    L1_2 = print
    L2_2 = "The user ("
    L3_2 = L0_2
    L4_2 = ") has not started fishing but is initializing fishing minigame. Is this user trying to glitch something?"
    L2_2 = L2_2 .. L3_2 .. L4_2
    L1_2(L2_2)
    return
  end
  L1_2 = source
  L0_2 = L15_1
  L0_2 = L0_2[L1_2]
  L1_2 = os
  L1_2 = L1_2.time
  L1_2 = L1_2()
  L0_2.time_start = L1_2
  L1_2 = source
  L0_2 = L15_1
  L0_2 = L0_2[L1_2]
  L0_2.started = true
end
L17_1(L18_1, L19_1)
L17_1 = Utils
L17_1 = L17_1.Callback
L17_1 = L17_1.RegisterServerCallback
L18_1 = "fishing_simulator:generateFish"
function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = os
  L3_2 = L3_2.time
  L3_2 = L3_2()
  L4_2 = A0_2
  L5_2 = Wrapper
  L6_2 = L4_2
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    L2_3 = L4_2
    L1_3 = L15_1
    L1_3 = L1_3[L2_3]
    if L1_3 then
      L2_3 = L4_2
      L1_3 = L15_1
      L1_3 = L1_3[L2_3]
      L1_3 = L1_3.started
      if L1_3 then
        goto lbl_19
      end
    end
    L1_3 = print
    L2_3 = "The user ("
    L3_3 = A0_3
    L4_3 = ") has not started fishing but is generating a fish. Is this user trying to glitch something?"
    L2_3 = L2_3 .. L3_3 .. L4_3
    L1_3(L2_3)
    do return end
    ::lbl_19::
    L2_3 = L4_2
    L1_3 = L15_1
    L1_3 = L1_3[L2_3]
    L1_3 = L1_3.time_hook
    L3_3 = L4_2
    L2_3 = L15_1
    L2_3 = L2_3[L3_3]
    L2_3 = L2_3.time_bait
    L4_3 = L4_2
    L3_3 = L15_1
    L3_3 = L3_3[L4_3]
    L3_3 = L3_3.time_start
    L4_3 = L3_2
    L4_3 = L4_3 - L3_3
    L6_3 = L4_2
    L5_3 = L15_1
    L5_3[L6_3] = nil
    L5_3 = L2_3 - 2
    if not (L4_3 < L5_3) then
      L5_3 = L2_3 + L1_3
      L5_3 = L5_3 + 2
      if not (L4_3 > L5_3) then
        goto lbl_71
      end
    end
    L5_3 = print
    L6_3 = "The user ("
    L7_3 = A0_3
    L8_3 = ") is ending the minigame before he is expected to. Is this user trying to glitch something?"
    L6_3 = L6_3 .. L7_3 .. L8_3
    L5_3(L6_3)
    L5_3 = print
    L6_3 = "Data: time_start: "
    L7_3 = L3_3
    L8_3 = ", time_elapsed: "
    L9_3 = L4_3
    L10_3 = ", time_bait: "
    L11_3 = L2_3
    L12_3 = ", time_hook: "
    L13_3 = L1_3
    L14_3 = ", time_final: "
    L15_3 = L2_3 + L1_3
    L15_3 = L15_3 + 2
    L16_3 = ""
    L6_3 = L6_3 .. L7_3 .. L8_3 .. L9_3 .. L10_3 .. L11_3 .. L12_3 .. L13_3 .. L14_3 .. L15_3 .. L16_3
    L5_3(L6_3)
    do return end
    ::lbl_71::
    L5_3 = isAreaValid
    L6_3 = A2_2
    L5_3 = L5_3(L6_3)
    if not L5_3 then
      L5_3 = print
      L6_3 = "jon_fishing_simulator:generateFish: Invalid area: "
      L7_3 = A2_2
      if not L7_3 then
        L7_3 = "undefined"
      end
      L6_3 = L6_3 .. L7_3
      L5_3(L6_3)
      return
    end
    L5_3 = hasFisherJob
    L6_3 = L4_2
    L5_3 = L5_3(L6_3)
    if not L5_3 then
      L5_3 = TriggerClientEvent
      L6_3 = "jon_fishing_simulator:Notify"
      L7_3 = L4_2
      L8_3 = "error"
      L9_3 = Utils
      L9_3 = L9_3.translate
      L10_3 = "no_permission"
      L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3 = L9_3(L10_3)
      L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3)
      return
    end
    L5_3 = getDataFishing
    L6_3 = A0_3
    L5_3 = L5_3(L6_3)
    L6_3 = generateFishToReceive
    L7_3 = L5_3
    L8_3 = A2_2
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = Config
    L7_3 = L7_3.fishes_available
    L7_3 = L7_3[L6_3]
    L7_3.id = L6_3
    L9_3 = L4_2
    L8_3 = L16_1
    L8_3[L9_3] = L6_3
    L8_3 = A1_2
    L9_3 = {}
    L9_3.fish_data = L7_3
    L8_3(L9_3)
  end
  L5_2(L6_2, L7_2)
end
L17_1(L18_1, L19_1)
L17_1 = RegisterServerEvent
L18_1 = "jon_fishing_simulator:receiveFish"
L17_1(L18_1)
L17_1 = AddEventHandler
L18_1 = "jon_fishing_simulator:receiveFish"
function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = source
  L3_2 = Utils
  L3_2 = L3_2.Framework
  L3_2 = L3_2.getPlayerId
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L16_1
  L4_2 = L4_2[L2_2]
  if not L4_2 then
    L5_2 = print
    L6_2 = "Fish not found in jon_fishing_simulator:receiveFish("
    L7_2 = A0_2
    L8_2 = ") for user: "
    L9_2 = L3_2
    L10_2 = ". Is this user trying to glitch something?"
    L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2
    L5_2(L6_2)
    return
  end
  L5_2 = L16_1
  L5_2[L2_2] = nil
  L5_2 = isAreaValid
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = print
    L6_2 = "jon_fishing_simulator:receiveFish: Invalid area: "
    L7_2 = A0_2 or L7_2
    if not A0_2 then
      L7_2 = "undefined"
    end
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
    return
  end
  L5_2 = beforeReceiveFish
  L6_2 = L2_2
  L7_2 = L4_2
  L8_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    return
  end
  L5_2 = Config
  L5_2 = L5_2.fishes_available
  L5_2 = L5_2[L4_2]
  L6_2 = giveplayerXp
  L7_2 = L3_2
  L8_2 = L5_2.exp
  L6_2(L7_2, L8_2)
  L6_2 = [[
		INSERT INTO `fishing_simulator_fishes_caught` (user_id, fish_rarity, amount)
		VALUES (@user_id, @fish_rarity, 1)
		ON DUPLICATE KEY UPDATE amount = amount + 1
	]]
  L7_2 = Utils
  L7_2 = L7_2.Database
  L7_2 = L7_2.execute
  L8_2 = L6_2
  L9_2 = {}
  L9_2["@user_id"] = L3_2
  L10_2 = L5_2.rarity
  L9_2["@fish_rarity"] = L10_2
  L7_2(L8_2, L9_2)
  L7_2 = L9_1
  if L7_2 then
    L7_2 = L9_1.id
    if L7_2 then
      L7_2 = json
      L7_2 = L7_2.decode
      L8_2 = L9_1.location
      L7_2 = L7_2(L8_2)
      L8_2 = GetEntityCoords
      L9_2 = GetPlayerPed
      L10_2 = L2_2
      L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L9_2(L10_2)
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L9_2 = vector3
      L10_2 = L7_2[1]
      L11_2 = L7_2[2]
      L12_2 = L7_2[3]
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L9_2 = L8_2 - L9_2
      L9_2 = #L9_2
      L10_2 = Config
      L10_2 = L10_2.fishing_tournaments
      L10_2 = L10_2.radius
      if L9_2 < L10_2 then
        L10_2 = "SELECT * FROM `fishing_simulator_tournaments_users` WHERE user_id = @user_id and tournament_id = @tournament_id"
        L11_2 = Utils
        L11_2 = L11_2.Database
        L11_2 = L11_2.fetchAll
        L12_2 = L10_2
        L13_2 = {}
        L13_2["@user_id"] = L3_2
        L14_2 = L9_1.id
        L13_2["@tournament_id"] = L14_2
        L11_2 = L11_2(L12_2, L13_2)
        L11_2 = L11_2[1]
        if L11_2 then
          L12_2 = Config
          L12_2 = L12_2.fishing_tournaments
          L12_2 = L12_2.fish_values
          L13_2 = L5_2.rarity
          L12_2 = L12_2[L13_2]
          if not L12_2 then
            L12_2 = 1
          end
          L13_2 = "UPDATE `fishing_simulator_tournaments_users` SET catches = catches + @catch WHERE user_id = @user_id and tournament_id = @tournament_id"
          L14_2 = Utils
          L14_2 = L14_2.Database
          L14_2 = L14_2.execute
          L15_2 = L13_2
          L16_2 = {}
          L16_2["@user_id"] = L3_2
          L17_2 = L9_1.id
          L16_2["@tournament_id"] = L17_2
          L16_2["@catch"] = L12_2
          L14_2(L15_2, L16_2)
          L14_2 = TriggerClientEvent
          L15_2 = "jon_fishing_simulator:Notify"
          L16_2 = L2_2
          L17_2 = "success"
          L18_2 = Utils
          L18_2 = L18_2.translate
          L19_2 = "tournament_fish_caught"
          L18_2 = L18_2(L19_2)
          L19_2 = L18_2
          L18_2 = L18_2.format
          L20_2 = L12_2
          L18_2, L19_2, L20_2 = L18_2(L19_2, L20_2)
          L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
        end
      end
    end
  end
  if not A1_2 then
    L7_2 = TriggerClientEvent
    L8_2 = "jon_fishing_simulator:StopFishingGetFish"
    L9_2 = L2_2
    L7_2(L8_2, L9_2)
    L7_2 = userCatchFish
    L8_2 = L2_2
    L9_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L7_2 = userCannotCarryFish
      L8_2 = L2_2
      L9_2 = L4_2
      L10_2 = 1
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = TriggerClientEvent
      L8_2 = "jon_fishing_simulator:Notify"
      L9_2 = L2_2
      L10_2 = "error"
      L11_2 = Utils
      L11_2 = L11_2.translate
      L12_2 = "cant_carry_item"
      L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L11_2(L12_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      return
    end
  end
  L7_2 = afterReceiveFish
  L8_2 = L2_2
  L9_2 = L4_2
  L10_2 = A1_2
  L7_2(L8_2, L9_2, L10_2)
end
L17_1(L18_1, L19_1)
function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = "SELECT * FROM `fishing_simulator_users` WHERE user_id = @user_id"
  L2_2 = Utils
  L2_2 = L2_2.Database
  L2_2 = L2_2.fetchAll
  L3_2 = L1_2
  L4_2 = {}
  L4_2["@user_id"] = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2[1]
  if nil == L2_2 then
    L3_2 = "INSERT INTO `fishing_simulator_users` (user_id) VALUES (@user_id);"
    L4_2 = Utils
    L4_2 = L4_2.Database
    L4_2 = L4_2.execute
    L5_2 = L3_2
    L6_2 = {}
    L6_2["@user_id"] = A0_2
    L4_2(L5_2, L6_2)
    L4_2 = "SELECT * FROM `fishing_simulator_users` WHERE user_id = @user_id"
    L5_2 = Utils
    L5_2 = L5_2.Database
    L5_2 = L5_2.fetchAll
    L6_2 = L4_2
    L7_2 = {}
    L7_2["@user_id"] = A0_2
    L5_2 = L5_2(L6_2, L7_2)
    L2_2 = L5_2[1]
  end
  return L2_2
end
getDataFishing = L17_1
function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = getPlayerLevel
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = "UPDATE `fishing_simulator_users` SET exp = exp + @exp_amount WHERE user_id = @user_id"
  L4_2 = Utils
  L4_2 = L4_2.Database
  L4_2 = L4_2.execute
  L5_2 = L3_2
  L6_2 = {}
  L6_2["@exp_amount"] = A1_2
  L6_2["@user_id"] = A0_2
  L4_2(L5_2, L6_2)
  L4_2 = getPlayerLevel
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  if L2_2 < L4_2 then
    L5_2 = "UPDATE `fishing_simulator_users` SET skill_points = skill_points + @skill WHERE user_id = @user_id"
    L6_2 = Utils
    L6_2 = L6_2.Database
    L6_2 = L6_2.execute
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = L4_2 - L2_2
    L8_2["@skill"] = L9_2
    L8_2["@user_id"] = A0_2
    L6_2(L7_2, L8_2)
    L6_2 = Utils
    L6_2 = L6_2.Framework
    L6_2 = L6_2.getPlayerSource
    L7_2 = A0_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = TriggerClientEvent
      L8_2 = "jon_fishing_simulator:Notify"
      L9_2 = L6_2
      L10_2 = "success"
      L11_2 = Utils
      L11_2 = L11_2.translate
      L12_2 = "new_level"
      L11_2 = L11_2(L12_2)
      L12_2 = L11_2
      L11_2 = L11_2.format
      L13_2 = L4_2
      L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
end
giveplayerXp = L17_1
function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = Utils
  L2_2 = L2_2.Table
  L2_2 = L2_2.deepCopy
  L3_2 = Config
  L3_2 = L3_2.fishing_difficulties
  L3_2 = L3_2.fish_probability_by_level
  L4_2 = A1_2
  L5_2 = "_upgrade"
  L4_2 = L4_2 .. L5_2
  L4_2 = A0_2[L4_2]
  L4_2 = L4_2 + 1
  L3_2 = L3_2[L4_2]
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.user_id
  L4_2 = L12_1
  L4_2 = L4_2[L3_2]
  L4_2 = L4_2.rod
  L5_2 = Utils
  L5_2 = L5_2.Math
  L5_2 = L5_2.weightedRandom
  L6_2 = L2_2
  L7_2 = Config
  L7_2 = L7_2.equipments_upgrades
  L7_2 = L7_2.rod
  L8_2 = L4_2.item
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.bonus
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Utils
  L6_2 = L6_2.Math
  L6_2 = L6_2.getRandomKeyFromTable
  L7_2 = getFishesByAreaAndRarity
  L8_2 = A1_2
  L9_2 = L11_1
  L9_2 = L9_2[L5_2]
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  return L6_2(L7_2, L8_2, L9_2)
end
generateFishToReceive = L17_1
function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = getRandomNumber
  L2_2 = Config
  L2_2 = L2_2.fishing_difficulties
  L2_2 = L2_2.hook_fish_wait
  L2_2 = L2_2.min
  L3_2 = Config
  L3_2 = L3_2.fishing_difficulties
  L3_2 = L3_2.hook_fish_wait
  L3_2 = L3_2.max
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = Config
  L2_2 = L2_2.equipments_upgrades
  L2_2 = L2_2.hook
  L2_2 = L2_2[A0_2]
  L2_2 = L2_2.bonus
  L2_2 = L2_2 / 100
  L2_2 = 1 + L2_2
  L1_2 = L1_2 * L2_2
  return L1_2
end
getTimeToHook = L17_1
function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = getRandomNumber
  L2_2 = Config
  L2_2 = L2_2.fishing_difficulties
  L2_2 = L2_2.bait_hook_wait
  L2_2 = L2_2.min
  L3_2 = Config
  L3_2 = L3_2.fishing_difficulties
  L3_2 = L3_2.bait_hook_wait
  L3_2 = L3_2.max
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = Config
  L2_2 = L2_2.equipments_upgrades
  L2_2 = L2_2.bait
  L2_2 = L2_2[A0_2]
  L2_2 = L2_2.bonus
  L2_2 = L2_2 / 100
  L3_2 = 1
  L2_2 = L3_2 - L2_2
  L1_2 = L1_2 * L2_2
  return L1_2
end
getTimeToBait = L17_1
function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = math
  L3_2 = L3_2.random
  L3_2 = L3_2()
  L4_2 = A1_2 - A0_2
  L4_2 = L4_2 + 1
  L3_2 = L3_2 * L4_2
  L3_2 = L3_2 + A0_2
  return L2_2(L3_2)
end
getRandomNumber = L17_1
function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = Config
  L4_2 = L4_2.fishes_available
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L8_2.rarity
    if L9_2 == A1_2 then
      L9_2 = ipairs
      L10_2 = L8_2.areas
      L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
      for L13_2, L14_2 in L9_2, L10_2, L11_2, L12_2 do
        if L14_2 == A0_2 then
          L2_2[L7_2] = L8_2
          break
        end
      end
    end
  end
  return L2_2
end
getFishesByAreaAndRarity = L17_1
function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = Config
  L3_2 = L3_2.fishes_available
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2.areas
    L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
    for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do
      if L13_2 == A0_2 then
        L1_2[L6_2] = L7_2
        break
      end
    end
  end
  return L1_2
end
getFishesByArea = L17_1
function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = Config
  L3_2 = L3_2.fishes_available
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2.rarity
    if L8_2 == A0_2 then
      L1_2[L6_2] = L7_2
    end
  end
  return L1_2
end
getFishesByRarity = L17_1
function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Utils
  L1_2 = L1_2.Table
  L1_2 = L1_2.contains
  L2_2 = L10_1
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end
isAreaValid = L17_1
L17_1 = Citizen
L17_1 = L17_1.CreateThread
function L18_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L0_2 = Wait
  L1_2 = 1000
  L0_2(L1_2)
  while true do
    L0_2 = L3_1
    if L0_2 then
      break
    end
    L0_2 = Wait
    L1_2 = 100
    L0_2(L1_2)
  end
  L0_2 = assert
  L1_2 = Config
  L1_2 = L1_2.fishing_locations
  L2_2 = "^3You have errors in your config file, consider fixing it or redownload the original config.^7"
  L0_2(L1_2, L2_2)
  L0_2 = assert
  L1_2 = GetResourceState
  L2_2 = "jon_utils"
  L1_2 = L1_2(L2_2)
  L1_2 = "started" == L1_2
  L2_2 = "^3The '^1jon_utils^3' file is missing. Please refer to the documentation for installation instructions: ^7https://docs.lixeirocharmoso.com/fishing_simulator/installation^7"
  L0_2(L1_2, L2_2)
  L0_2 = Utils
  L0_2 = L0_2.Math
  L0_2 = L0_2.checkIfCurrentVersionisOutdated
  L1_2 = L0_1
  L2_2 = Utils
  L2_2 = L2_2.Version
  L0_2 = L0_2(L1_2, L2_2)
  if L0_2 then
    L0_2 = true
    L1_1 = L0_2
    L0_2 = error
    L1_2 = "^3The script requires 'jon_utils' in version ^1"
    L2_2 = L0_1
    L3_2 = "^3, but you currently have version ^1"
    L4_2 = Utils
    L4_2 = L4_2.Version
    L5_2 = "^3. Please update your 'jon_utils' script to the latest version: https://github.com/LeonardoSoares98/jon_utils/releases/latest/download/jon_utils.zip^7"
    L1_2 = L1_2 .. L2_2 .. L3_2 .. L4_2 .. L5_2
    L0_2(L1_2)
  end
  L0_2 = checkIfFrameworkWasLoaded
  L0_2()
  L0_2 = checkScriptName
  L0_2()
  L0_2 = Utils
  L0_2 = L0_2.loadLanguageFile
  L1_2 = Lang
  L0_2(L1_2)
  L0_2 = runCreateTableQueries
  L0_2()
  L0_2 = Utils
  L0_2 = L0_2.Database
  L0_2 = L0_2.execute
  L1_2 = "UPDATE `fishing_simulator_available_dives` SET progress = NULL"
  L2_2 = {}
  L0_2(L1_2, L2_2)
  L0_2 = Utils
  L0_2 = L0_2.Database
  L0_2 = L0_2.execute
  L1_2 = "UPDATE `fishing_simulator_available_contracts` SET progress = NULL"
  L2_2 = {}
  L0_2(L1_2, L2_2)
  L0_2 = {}
  L1_2 = {}
  L2_2 = {}
  L3_2 = "fishing_tournaments"
  L2_2[1] = L3_2
  L1_2.config_path = L2_2
  L2_2 = {}
  L2_2.enabled = true
  L2_2.command = "fish_tournament"
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = 12
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = 21
  L8_2 = 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Sunday = L4_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = 12
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = 21
  L8_2 = 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Monday = L4_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = 12
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = 21
  L8_2 = 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Tuesday = L4_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = 12
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = 21
  L8_2 = 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Wednesday = L4_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = 12
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = 21
  L8_2 = 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Thursday = L4_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = 12
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = 21
  L8_2 = 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Friday = L4_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = 12
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = 21
  L8_2 = 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Saturday = L4_2
  L2_2.schedule = L3_2
  L2_2.alert_time_before_start = 8
  L2_2.min_participants = 0
  L2_2.event_duration = 30
  L2_2.entry_fee = 200
  L2_2.radius = 60
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L5_2.label = "gold_medal"
  L5_2.display_name = "Gold Medal"
  L5_2.amount = 1
  L4_2.item = L5_2
  L4_2.money = 1000
  L4_2.exp = 2000
  L3_2[1] = L4_2
  L4_2 = {}
  L4_2.item = nil
  L4_2.money = 700
  L4_2.exp = 1500
  L3_2[2] = L4_2
  L4_2 = {}
  L4_2.item = nil
  L4_2.money = 600
  L4_2.exp = 1000
  L3_2[3] = L4_2
  L2_2.prizes = L3_2
  L3_2 = {}
  L3_2.common = 10
  L3_2.uncommon = 12
  L3_2.rare = 15
  L3_2.legendary = 20
  L3_2.mythic = 30
  L2_2.fish_values = L3_2
  L3_2 = {}
  L3_2.id = 68
  L3_2.name = "Fishing Tournament"
  L3_2.color = 5
  L3_2.scale = 0.6
  L2_2.blip = L3_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = -2477.66
  L6_2 = 4243.59
  L7_2 = 1.39
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L5_2 = {}
  L6_2 = -1588.18
  L7_2 = 5208.35
  L8_2 = 4.06
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L6_2 = {}
  L7_2 = -260.53
  L8_2 = 6620.3
  L9_2 = 7.41
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L7_2 = {}
  L8_2 = 714.21
  L9_2 = 4146.69
  L10_2 = 35.78
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L8_2 = {}
  L9_2 = -2082.54
  L10_2 = 2614.12
  L11_2 = 3.08
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L9_2 = {}
  L10_2 = -237.95
  L11_2 = 4262.89
  L12_2 = 30.42
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L2_2.locations = L3_2
  L1_2.default_value = L2_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = "fishing_tournaments"
  L5_2 = "prizes"
  L6_2 = 1
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L2_2.config_path = L3_2
  L3_2 = {}
  L4_2 = {}
  L4_2.label = "gold_medal"
  L4_2.display_name = "Gold Medal"
  L4_2.amount = 1
  L3_2.item = L4_2
  L3_2.money = 1000
  L3_2.exp = 2000
  L2_2.default_value = L3_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = "fishing_tournaments"
  L6_2 = "prizes"
  L7_2 = 2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L3_2.config_path = L4_2
  L4_2 = {}
  L4_2.item = nil
  L4_2.money = 700
  L4_2.exp = 1500
  L3_2.default_value = L4_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = "fishing_tournaments"
  L7_2 = "prizes"
  L8_2 = 3
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L4_2.config_path = L5_2
  L5_2 = {}
  L5_2.item = nil
  L5_2.money = 600
  L5_2.exp = 1000
  L4_2.default_value = L5_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = "disable_fishing_line"
  L6_2[1] = L7_2
  L5_2.config_path = L6_2
  L5_2.default_value = false
  L0_2[1] = L1_2
  L0_2[2] = L2_2
  L0_2[3] = L3_2
  L0_2[4] = L4_2
  L0_2[5] = L5_2
  L1_2 = Utils
  L1_2 = L1_2.validateConfig
  L2_2 = Config
  L3_2 = L0_2
  L1_2 = L1_2(L2_2, L3_2)
  Config = L1_2
  L1_2 = Wait
  L2_2 = 1000
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = {}
  L3_2 = {}
  L4_2 = Utils
  L4_2 = L4_2.Database
  L4_2 = L4_2.validateTableColumns
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  L5_2 = "ALTER TABLE `fishing_simulator_users` CHANGE `user_id` `user_id` VARCHAR(50) CHARACTER SET %s COLLATE %s NOT NULL"
  L6_2 = "ALTER TABLE `fishing_simulator_fishes_caught` CHANGE `user_id` `user_id` VARCHAR(50) CHARACTER SET %s COLLATE %s NOT NULL"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = Utils
  L5_2 = L5_2.Framework
  L5_2 = L5_2.validateTableCollations
  L6_2 = "fishing_simulator_users"
  L7_2 = "user_id"
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = {}
  L6_2 = "onAccessLocation"
  L7_2 = "userCatchFish"
  L8_2 = "beforeDepositMoney"
  L9_2 = "beforeWithdrawMoney"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L6_2 = Utils
  L6_2 = L6_2.validateFunctions
  L7_2 = L5_2
  L8_2 = "server_utils.lua"
  L6_2(L7_2, L8_2)
  L6_2 = searchForErrorsInConfig
  L6_2()
  L6_2 = searchForDataIssuesInDatabase
  L6_2()
  L6_2 = registerUsableItems
  L6_2()
  L6_2 = generateFisherAvailableContractsThread
  L6_2()
  L6_2 = generateFisherAvailableDivesThread
  L6_2()
  L6_2 = processPropertyDegradation
  L6_2()
  L6_2 = updateLoansThread
  L6_2()
  L6_2 = checkTournamentStarts
  L6_2()
end
L17_1(L18_1)
function L17_1()
  local L0_2, L1_2, L2_2
  L0_2 = assert
  L1_2 = Utils
  L1_2 = L1_2.Framework
  L1_2 = L1_2.getPlayerId
  L2_2 = "^3The framework wasn't loaded in the '^1jon_utils^3' resource. Please check if the '^1Config.framework^3' is correctly set to your framework, and make sure there are no errors in your file. For more information, refer to the documentation at '^7https://docs.lixeirocharmoso.com/^3'.^7"
  L0_2(L1_2, L2_2)
end
checkIfFrameworkWasLoaded = L17_1
function L17_1()
  local L0_2, L1_2, L2_2
  L0_2 = assert
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  L1_2 = "jon_fishing_simulator" == L1_2
  L2_2 = "^3The script name does not match the expected resource name. Please ensure that the current resource name is set to '^1jon_fishing_simulator^7'."
  L0_2(L1_2, L2_2)
end
checkScriptName = L17_1
function L17_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L0_2 = {}
  L1_2 = {}
  L2_2 = pairs
  L3_2 = Config
  L3_2 = L3_2.fishes_available
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.weight
    L3_3 = A1_3.weight
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2.rarity
    L8_2 = L0_2[L8_2]
    if not L8_2 then
      L8_2 = L7_2.rarity
      L9_2 = {}
      L0_2[L8_2] = L9_2
    end
    L8_2 = pairs
    L9_2 = L7_2.areas
    L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
    for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do
      L14_2 = L7_2.rarity
      L14_2 = L0_2[L14_2]
      L14_2 = L14_2[L13_2]
      if not L14_2 then
        L14_2 = L7_2.rarity
        L14_2 = L0_2[L14_2]
        L15_2 = {}
        L14_2[L13_2] = L15_2
      end
      L14_2 = L7_2.illegal
      if not L14_2 then
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L7_2.rarity
        L15_2 = L0_2[L15_2]
        L15_2 = L15_2[L13_2]
        L16_2 = L7_2.name
        L17_2 = " - "
        L18_2 = L7_2.weight
        L19_2 = "kg - $"
        L20_2 = L7_2.sale_value
        L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2
        L14_2(L15_2, L16_2)
      end
    end
  end
  L2_2 = pairs
  L3_2 = Config
  L3_2 = L3_2.available_contracts
  L3_2 = L3_2.contracts
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = 0
    L9_2 = pairs
    L10_2 = L7_2.required_items
    L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
    for L13_2, L14_2 in L9_2, L10_2, L11_2, L12_2 do
      L15_2 = Config
      L15_2 = L15_2.fishes_available
      L16_2 = L14_2.name
      L15_2 = L15_2[L16_2]
      L15_2 = L15_2.sale_value
      L16_2 = L14_2.amount
      L15_2 = L15_2 * L16_2
      L8_2 = L8_2 + L15_2
    end
  end
  L2_2 = {}
  L3_2 = "image"
  L4_2 = "name"
  L5_2 = "weight"
  L6_2 = "sale_value"
  L7_2 = "rarity"
  L8_2 = "exp"
  L9_2 = "areas"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L2_2[7] = L9_2
  L3_2 = pairs
  L4_2 = Config
  L4_2 = L4_2.fishes_available
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = false
    L10_2 = pairs
    L11_2 = L8_2.areas
    L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
    for L14_2, L15_2 in L10_2, L11_2, L12_2, L13_2 do
      L16_2 = Utils
      L16_2 = L16_2.Table
      L16_2 = L16_2.contains
      L17_2 = L10_1
      L18_2 = L15_2
      L16_2 = L16_2(L17_2, L18_2)
      if not L16_2 then
        L9_2 = true
        L16_2 = print
        L17_2 = string
        L17_2 = L17_2.format
        L18_2 = "^1Error in your config:^3 Fish '^1%s^3' has an invalid area: '^1%s^3'. The valid options are: ^1%s^7"
        L19_2 = L7_2
        L20_2 = L15_2
        L21_2 = table
        L21_2 = L21_2.concat
        L22_2 = L10_1
        L23_2 = "^3, ^1"
        L21_2, L22_2, L23_2 = L21_2(L22_2, L23_2)
        L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
        L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      end
    end
    L10_2 = Utils
    L10_2 = L10_2.Table
    L10_2 = L10_2.contains
    L11_2 = L11_1
    L12_2 = L8_2.rarity
    L10_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      L9_2 = true
      L10_2 = print
      L11_2 = string
      L11_2 = L11_2.format
      L12_2 = "^1Error in your config:^3 Fish '^1%s^3' has an invalid rarity: '^1%s^3'. The valid options are: ^1%s^7"
      L13_2 = L7_2
      L14_2 = L8_2.rarity
      L15_2 = table
      L15_2 = L15_2.concat
      L16_2 = L11_1
      L17_2 = "^3, ^1"
      L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L15_2(L16_2, L17_2)
      L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    end
    L10_2 = pairs
    L11_2 = L2_2
    L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
    for L14_2, L15_2 in L10_2, L11_2, L12_2, L13_2 do
      L16_2 = L8_2[L15_2]
      if not L16_2 then
        L9_2 = true
        L16_2 = print
        L17_2 = string
        L17_2 = L17_2.format
        L18_2 = "^1Error in your config:^3 Fish '^1%s^3' is missing the required parameter: '^1%s^3'^7"
        L19_2 = L7_2
        L20_2 = L15_2
        L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L17_2(L18_2, L19_2, L20_2)
        L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      end
    end
    if L9_2 then
      L10_2 = Config
      L10_2 = L10_2.fishes_available
      L10_2[L7_2] = nil
    end
  end
  L3_2 = pairs
  L4_2 = Config
  L4_2 = L4_2.available_contracts
  L4_2 = L4_2.contracts
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = Utils
    L9_2 = L9_2.translate
    L10_2 = L8_2.name
    L9_2 = L9_2(L10_2)
    L8_2.name = L9_2
    L9_2 = Utils
    L9_2 = L9_2.translate
    L10_2 = L8_2.description
    L9_2 = L9_2(L10_2)
    L8_2.description = L9_2
    L9_2 = pairs
    L10_2 = L8_2.required_items
    L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
    for L13_2, L14_2 in L9_2, L10_2, L11_2, L12_2 do
      L15_2 = L14_2.name
      if L15_2 then
        L15_2 = Config
        L15_2 = L15_2.fishes_available
        L16_2 = L14_2.name
        L15_2 = L15_2[L16_2]
        if L15_2 then
          L16_2 = L14_2.display_name
          if not L16_2 then
            L16_2 = L15_2.name
          end
          L14_2.display_name = L16_2
        else
          L16_2 = L14_2.display_name
          if not L16_2 then
            L16_2 = L14_2.name
          end
          L14_2.display_name = L16_2
        end
      end
    end
  end
  L3_2 = pairs
  L4_2 = Config
  L4_2 = L4_2.available_dives
  L4_2 = L4_2.dives
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = Utils
    L9_2 = L9_2.translate
    L10_2 = L8_2.name
    L9_2 = L9_2(L10_2)
    L8_2.name = L9_2
    L9_2 = Utils
    L9_2 = L9_2.translate
    L10_2 = L8_2.description
    L9_2 = L9_2(L10_2)
    L8_2.description = L9_2
  end
  L3_2 = pairs
  L4_2 = Config
  L4_2 = L4_2.fishes_available
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = pairs
    L10_2 = L11_1
    L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
    for L13_2, L14_2 in L9_2, L10_2, L11_2, L12_2 do
      L15_2 = L8_2.rarity
      if L14_2 == L15_2 then
        L8_2.level = L13_2
      end
    end
  end
  L3_2 = Config
  L3_2 = L3_2.fish_prices
  L3_2 = L3_2.enable
  if L3_2 then
    L3_2 = pairs
    L4_2 = Config
    L4_2 = L4_2.fishes_available
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
    for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
      L9_2 = Config
      L9_2 = L9_2.fish_prices
      L9_2 = L9_2.prices
      L10_2 = L8_2.rarity
      L9_2 = L9_2[L10_2]
      if L9_2 then
        L10_2 = math
        L10_2 = L10_2.random
        L11_2 = L9_2.min
        L12_2 = L9_2.max
        L10_2 = L10_2(L11_2, L12_2)
        L8_2.sale_value = L10_2
      end
    end
  end
end
searchForErrorsInConfig = L17_1
function L17_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L0_2 = {}
  L1_2 = pairs
  L2_2 = Config
  L2_2 = L2_2.available_items_store
  L2_2 = L2_2.property
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L0_2
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
  end
  L1_2 = string
  L1_2 = L1_2.format
  L2_2 = "SELECT id, property FROM `fishing_simulator_properties` WHERE property NOT IN ('%s')"
  L3_2 = table
  L3_2 = L3_2.concat
  L4_2 = L0_2
  L5_2 = "','"
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L3_2(L4_2, L5_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L2_2 = Utils
  L2_2 = L2_2.Database
  L2_2 = L2_2.fetchAll
  L3_2 = L1_2
  L4_2 = {}
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = pairs
  L5_2 = Config
  L5_2 = L5_2.available_items_store
  L5_2 = L5_2.vehicle
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
  end
  L4_2 = pairs
  L5_2 = Config
  L5_2 = L5_2.available_items_store
  L5_2 = L5_2.boat
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
  end
  L4_2 = string
  L4_2 = L4_2.format
  L5_2 = "SELECT id, vehicle FROM `fishing_simulator_vehicles` WHERE vehicle NOT IN ('%s')"
  L6_2 = table
  L6_2 = L6_2.concat
  L7_2 = L3_2
  L8_2 = "','"
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L6_2(L7_2, L8_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L5_2 = Utils
  L5_2 = L5_2.Database
  L5_2 = L5_2.fetchAll
  L6_2 = L4_2
  L7_2 = {}
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = GetCurrentResourceName
  L6_2 = L6_2()
  L7_2 = #L2_2
  if not (L7_2 > 0) then
    L7_2 = #L5_2
    if not (L7_2 > 0) then
      goto lbl_93
    end
  end
  L7_2 = print
  L8_2 = "^8["
  L9_2 = L6_2
  L10_2 = "] DATABASE ISSUES:^3 The following issues were found in your database:^7"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2(L8_2)
  ::lbl_93::
  L7_2 = pairs
  L8_2 = L2_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
    L13_2 = print
    L14_2 = string
    L14_2 = L14_2.format
    L15_2 = "^8[%s]^3 Property ^1%s - %s^3 is in your ^1fishing_simulator_properties^3 table but not in your config.^7"
    L16_2 = L6_2
    L17_2 = L12_2.id
    L18_2 = L12_2.property
    L14_2, L15_2, L16_2, L17_2, L18_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L7_2 = pairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
    L13_2 = print
    L14_2 = string
    L14_2 = L14_2.format
    L15_2 = "^8[%s]^3 Vehicle ^1%s - %s^3 is in your ^1fishing_simulator_vehicles^3 table but not in your config.^7"
    L16_2 = L6_2
    L17_2 = L12_2.id
    L18_2 = L12_2.vehicle
    L14_2, L15_2, L16_2, L17_2, L18_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L7_2 = #L2_2
  if not (L7_2 > 0) then
    L7_2 = #L5_2
    if not (L7_2 > 0) then
      goto lbl_137
    end
  end
  L7_2 = print
  L8_2 = "^8["
  L9_2 = L6_2
  L10_2 = "] HOW TO RESOLVE ISSUES:^3 You can add missing data to the config or manually remove them from your database.^7"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2(L8_2)
  ::lbl_137::
end
searchForDataIssuesInDatabase = L17_1
function L17_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L0_2 = pairs
  L1_2 = Config
  L1_2 = L1_2.equipments_upgrades
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = pairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
      L12_2 = L11_2.is_scuba
      if L12_2 then
        L12_2 = Utils
        L12_2 = L12_2.Framework
        L12_2 = L12_2.registerUsableItem
        L13_2 = L10_2
        L14_2 = "jon_fishing_simulator:toggleswimsuit"
        L12_2(L13_2, L14_2)
      else
        L12_2 = Utils
        L12_2 = L12_2.Framework
        L12_2 = L12_2.registerUsableItem
        L13_2 = L10_2
        L14_2 = "jon_fishing_simulator:setEquipment"
        L15_2 = true
        L16_2 = L4_2
        L12_2(L13_2, L14_2, L15_2, L16_2)
      end
      L12_2 = Wait
      L13_2 = 10
      L12_2(L13_2)
    end
  end
end
registerUsableItems = L17_1
L17_1 = RegisterServerEvent
L18_1 = "jon_fishing_simulator:setEquipment"
L17_1(L18_1)
L17_1 = AddEventHandler
L18_1 = "jon_fishing_simulator:setEquipment"
function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = Config
  L4_2 = L4_2.equipments_upgrades
  L4_2 = L4_2[A3_2]
  if not L4_2 then
    return
  end
  L5_2 = L4_2[A1_2]
  if not L5_2 then
    return
  end
  L6_2 = getPlayerLevel
  L7_2 = A2_2
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.required_level
  if L6_2 >= L7_2 then
    L7_2 = L12_1
    L7_2 = L7_2[A2_2]
    if not L7_2 then
      L7_2 = L12_1
      L8_2 = {}
      L7_2[A2_2] = L8_2
    end
    L7_2 = L12_1
    L7_2 = L7_2[A2_2]
    L8_2 = {}
    L8_2.item = A1_2
    L9_2 = L5_2.bonus
    L8_2.bonus = L9_2
    L7_2[A3_2] = L8_2
    L7_2 = TriggerClientEvent
    L8_2 = "jon_fishing_simulator:Notify"
    L9_2 = A0_2
    L10_2 = "success"
    L11_2 = Utils
    L11_2 = L11_2.translate
    L12_2 = "equipment_equipped"
    L11_2, L12_2 = L11_2(L12_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    if "rod" == A3_2 then
      L7_2 = TriggerClientEvent
      L8_2 = "jon_fishing_simulator:startFishing"
      L9_2 = A0_2
      L7_2(L8_2, L9_2)
    end
  else
    L7_2 = TriggerClientEvent
    L8_2 = "jon_fishing_simulator:Notify"
    L9_2 = A0_2
    L10_2 = "error"
    L11_2 = Utils
    L11_2 = L11_2.translate
    L12_2 = "not_enough_level"
    L11_2, L12_2 = L11_2(L12_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  end
end
L17_1(L18_1, L19_1)
function L17_1()
  local L0_2, L1_2
  L0_2 = Config
  L0_2 = L0_2.create_table
  if false ~= L0_2 then
    L0_2 = Utils
    L0_2 = L0_2.Database
    L0_2 = L0_2.execute
    L1_2 = [[
			CREATE TABLE IF NOT EXISTS `fishing_simulator_available_contracts` (
				`id` INT(11) NOT NULL AUTO_INCREMENT,
				`name` VARCHAR(80) NOT NULL COLLATE 'utf8mb4_general_ci',
				`description` VARCHAR(255) NOT NULL COLLATE 'utf8mb4_general_ci',
				`image` VARCHAR(255) NOT NULL COLLATE 'utf8mb4_general_ci',
				`required_items` VARCHAR(255) NOT NULL COLLATE 'utf8mb4_general_ci',
				`money_reward` INT(11) NULL DEFAULT NULL,
				`item_reward` VARCHAR(255) NULL DEFAULT NULL COLLATE 'utf8mb4_general_ci',
				`delivery_location` VARCHAR(255) NOT NULL DEFAULT '' COLLATE 'utf8mb4_general_ci',
				`progress` VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb4_general_ci',
				`timestamp` INT(11) NOT NULL,
				PRIMARY KEY (`id`) USING BTREE
			)
			COLLATE='utf8mb4_general_ci'
			ENGINE=InnoDB
			;
		]]
    L0_2(L1_2)
    L0_2 = Utils
    L0_2 = L0_2.Database
    L0_2 = L0_2.execute
    L1_2 = [[
			CREATE TABLE IF NOT EXISTS `fishing_simulator_available_dives` (
				`id` INT(11) NOT NULL AUTO_INCREMENT,
				`name` VARCHAR(80) NOT NULL COLLATE 'utf8mb4_general_ci',
				`description` VARCHAR(255) NOT NULL COLLATE 'utf8mb4_general_ci',
				`image` VARCHAR(255) NOT NULL COLLATE 'utf8mb4_general_ci',
				`money_reward` INT(11) NULL DEFAULT NULL,
				`item_reward` VARCHAR(255) NULL DEFAULT NULL COLLATE 'utf8mb4_general_ci',
				`dive_location` VARCHAR(255) NOT NULL DEFAULT '' COLLATE 'utf8mb4_general_ci',
				`progress` VARCHAR(50) NULL DEFAULT NULL COLLATE 'utf8mb4_general_ci',
				`timestamp` INT(11) NOT NULL,
				PRIMARY KEY (`id`) USING BTREE
			)
			COLLATE='utf8mb4_general_ci'
			ENGINE=InnoDB
			;
		]]
    L0_2(L1_2)
    L0_2 = Utils
    L0_2 = L0_2.Database
    L0_2 = L0_2.execute
    L1_2 = [[
			CREATE TABLE IF NOT EXISTS `fishing_simulator_fishes_caught` (
				`user_id` VARCHAR(50) NOT NULL COLLATE 'utf8mb4_general_ci',
				`fish_rarity` VARCHAR(50) NOT NULL COLLATE 'utf8mb4_general_ci',
				`amount` INT(11) NOT NULL DEFAULT '0',
				PRIMARY KEY (`user_id`, `fish_rarity`) USING BTREE
			)
			COLLATE='utf8mb4_general_ci'
			ENGINE=InnoDB
			;
		]]
    L0_2(L1_2)
    L0_2 = Utils
    L0_2 = L0_2.Database
    L0_2 = L0_2.execute
    L1_2 = [[
			CREATE TABLE IF NOT EXISTS `fishing_simulator_loans` (
				`id` INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
				`user_id` VARCHAR(50) NOT NULL COLLATE 'utf8mb4_general_ci',
				`loan` INT(10) UNSIGNED NOT NULL DEFAULT '0',
				`remaining_amount` INT(10) UNSIGNED NOT NULL DEFAULT '0',
				`day_cost` INT(10) UNSIGNED NOT NULL DEFAULT '0',
				`taxes_on_day` INT(10) UNSIGNED NOT NULL DEFAULT '0',
				`timer` INT(10) UNSIGNED NOT NULL DEFAULT '0',
				PRIMARY KEY (`id`) USING BTREE
			)
			COLLATE='utf8mb4_general_ci'
			ENGINE=InnoDB
			;
		]]
    L0_2(L1_2)
    L0_2 = Utils
    L0_2 = L0_2.Database
    L0_2 = L0_2.execute
    L1_2 = [[
			CREATE TABLE IF NOT EXISTS `fishing_simulator_properties` (
				`id` INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
				`user_id` VARCHAR(50) NOT NULL COLLATE 'utf8mb4_general_ci',
				`property` VARCHAR(80) NOT NULL COLLATE 'utf8mb4_general_ci',
				`stock` LONGTEXT NOT NULL COLLATE 'utf8mb4_general_ci',
				`property_condition` INT(11) UNSIGNED NOT NULL DEFAULT '100',
				PRIMARY KEY (`id`) USING BTREE,
				INDEX `fishing_simulator_vehicle` (`user_id`, `property`) USING BTREE
			)
			COLLATE='utf8mb4_general_ci'
			ENGINE=InnoDB
			;
		]]
    L0_2(L1_2)
    L0_2 = Utils
    L0_2 = L0_2.Database
    L0_2 = L0_2.execute
    L1_2 = [[
			CREATE TABLE IF NOT EXISTS `fishing_simulator_users` (
				`user_id` VARCHAR(50) NOT NULL COLLATE 'utf8mb4_general_ci',
				`boats_upgrade` TINYINT(3) UNSIGNED NOT NULL DEFAULT '0',
				`vehicles_upgrade` TINYINT(3) UNSIGNED NOT NULL DEFAULT '0',
				`properties_upgrade` TINYINT(3) UNSIGNED NOT NULL DEFAULT '0',
				`sea_upgrade` TINYINT(3) UNSIGNED NOT NULL DEFAULT '0',
				`lake_upgrade` TINYINT(3) UNSIGNED NOT NULL DEFAULT '0',
				`river_upgrade` TINYINT(3) UNSIGNED NOT NULL DEFAULT '0',
				`swamp_upgrade` TINYINT(3) UNSIGNED NOT NULL DEFAULT '0',
				`money` DOUBLE NOT NULL DEFAULT '0',
				`exp` INT(11) NOT NULL DEFAULT '0',
				`skill_points` INT(11) NOT NULL DEFAULT '0',
				`total_money_earned` DOUBLE UNSIGNED NOT NULL DEFAULT '0',
				`total_money_spent` DOUBLE UNSIGNED NOT NULL DEFAULT '0',
				`total_dives` INT(10) UNSIGNED NOT NULL DEFAULT '0',
				`total_deliveries` INT(10) UNSIGNED NOT NULL DEFAULT '0',
				`loan_notify` TINYINT(3) UNSIGNED NOT NULL DEFAULT '0',
				`dark_theme` TINYINT(3) UNSIGNED NOT NULL DEFAULT '1',
				PRIMARY KEY (`user_id`) USING BTREE
			)
			COLLATE='utf8mb4_general_ci'
			ENGINE=InnoDB
			;
		]]
    L0_2(L1_2)
    L0_2 = Utils
    L0_2 = L0_2.Database
    L0_2 = L0_2.execute
    L1_2 = [[
			CREATE TABLE IF NOT EXISTS `fishing_simulator_vehicles` (
				`id` INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
				`user_id` VARCHAR(50) NOT NULL COLLATE 'utf8mb4_general_ci',
				`vehicle` VARCHAR(50) NOT NULL COLLATE 'utf8mb4_general_ci',
				`properties` LONGTEXT NOT NULL COLLATE 'utf8mb4_general_ci',
				`traveled_distance` INT(11) UNSIGNED NOT NULL DEFAULT '0',
				`health` INT(11) UNSIGNED NOT NULL DEFAULT '1000',
				`fuel` INT(11) UNSIGNED NOT NULL DEFAULT '100',
				`type` VARCHAR(50) NOT NULL COLLATE 'utf8mb4_general_ci',
				PRIMARY KEY (`id`) USING BTREE,
				INDEX `fishing_simulator_vehicle` (`user_id`, `vehicle`) USING BTREE
			)
			COLLATE='utf8mb4_general_ci'
			ENGINE=InnoDB
			;
		]]
    L0_2(L1_2)
    L0_2 = Utils
    L0_2 = L0_2.Database
    L0_2 = L0_2.execute
    L1_2 = [[
			CREATE TABLE IF NOT EXISTS `fishing_simulator_tournaments_users` (
				`user_id` VARCHAR(50) NOT NULL COLLATE 'utf8mb4_general_ci',
				`tournament_id` INT(11) NOT NULL,
				`catches` INT(11) NOT NULL DEFAULT '0',
				`user_name` VARCHAR(50) NOT NULL COLLATE 'utf8mb4_general_ci',
				PRIMARY KEY (`user_id`, `tournament_id`) USING BTREE
			)
			COLLATE='utf8mb4_general_ci'
			ENGINE=InnoDB
			;
		]]
    L0_2(L1_2)
    L0_2 = Utils
    L0_2 = L0_2.Database
    L0_2 = L0_2.execute
    L1_2 = [[
			CREATE TABLE IF NOT EXISTS `fishing_simulator_tournaments` (
				`id` INT(11) NOT NULL AUTO_INCREMENT,
				`location` VARCHAR(255) NOT NULL COLLATE 'utf8mb4_general_ci',
				`timestamp` INT(11) NOT NULL,
				`notified` TINYINT(4) NOT NULL DEFAULT '0',
				PRIMARY KEY (`id`) USING BTREE,
				UNIQUE INDEX `timestamp` (`timestamp`) USING BTREE
			)
			COLLATE='utf8mb4_general_ci'
			ENGINE=InnoDB
			;
		]]
    L0_2(L1_2)
  end
end
runCreateTableQueries = L17_1
