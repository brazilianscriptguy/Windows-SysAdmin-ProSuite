const getUser = (req, res) => {
  const target = req.params.username.toLowerCase();
  if (![req.loginName, req.user.upn].some((name) => name && name.toLowerCase() === target)) {
    return res.status(403).json({ error: "Forbidden" });
  }
  return res.json({ user: req.user });
};
module.exports = { getUser };
