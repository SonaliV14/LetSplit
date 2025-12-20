/*   ----------------------   API ENDPOINT DEFINITIONS    ----------------------   */

const BASE_URL = "/api";

const API_ENDPOINTS = {

  /*  USERS */
  USERS: {
    CREATE: `${BASE_URL}/users`,
    GET_ALL: `${BASE_URL}/users`,
    GET_BY_ID: (userId) => `${BASE_URL}/users/${userId}`,
    NOTIFICATIONS: (userId) => `${BASE_URL}/users/${userId}/notifications`
  },

  /* GROUPS */
  GROUPS: {
    CREATE: `${BASE_URL}/groups`,
    GET_ALL: `${BASE_URL}/groups`,
    ADD_MEMBERS: (groupId) => `${BASE_URL}/groups/${groupId}/members`,
    REMOVE_MEMBER: (groupId, userId) =>
      `${BASE_URL}/groups/${groupId}/members?userId=${userId}`,
    GET_BALANCES: (groupId) => `${BASE_URL}/groups/${groupId}/balances`,
    SIMPLIFY_DEBTS: (groupId) => `${BASE_URL}/groups/${groupId}/debts/simplify`
  },

  /*  EXPENSES  */
  EXPENSES: {
    ADD: (groupId) => `${BASE_URL}/groups/${groupId}/expenses`,
    GET_ALL: (groupId) => `${BASE_URL}/groups/${groupId}/expenses`
  },

  /* SETTLEMENTS */
  SETTLEMENTS: {
    SETTLE: (groupId) => `${BASE_URL}/groups/${groupId}/settlements`
  }
};

export default API_ENDPOINTS;

/*   ----------------------   API ENDPOINT DEFINITIONS    ----------------------   */

const BASE_URL = "/api";

const API_ENDPOINTS = {

  /*  USERS */
  USERS: {
    CREATE: `${BASE_URL}/users`,
    GET_ALL: `${BASE_URL}/users`,
    GET_BY_ID: (userId) => `${BASE_URL}/users/${userId}`,
    NOTIFICATIONS: (userId) => `${BASE_URL}/users/${userId}/notifications`
  },

  /* GROUPS */
  GROUPS: {
    CREATE: `${BASE_URL}/groups`,
    GET_ALL: `${BASE_URL}/groups`,
    ADD_MEMBERS: (groupId) => `${BASE_URL}/groups/${groupId}/members`,
    REMOVE_MEMBER: (groupId, userId) =>
      `${BASE_URL}/groups/${groupId}/members?userId=${userId}`,
    GET_BALANCES: (groupId) => `${BASE_URL}/groups/${groupId}/balances`,
    SIMPLIFY_DEBTS: (groupId) => `${BASE_URL}/groups/${groupId}/debts/simplify`
  },

  /*  EXPENSES  */
  EXPENSES: {
    ADD: (groupId) => `${BASE_URL}/groups/${groupId}/expenses`,
    GET_ALL: (groupId) => `${BASE_URL}/groups/${groupId}/expenses`
  },

  /* SETTLEMENTS */
  SETTLEMENTS: {
    SETTLE: (groupId) => `${BASE_URL}/groups/${groupId}/settlements`
  }
};

export default API_ENDPOINTS;
